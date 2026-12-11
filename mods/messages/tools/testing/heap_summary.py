#!/usr/bin/env python3
"""Summarize an ART heap dump (am dumpheap, raw Android HPROF or hprof-conv output).

usage: heap_summary.py DUMP.hprof [--top N] [--paths CLASS ...] [--diff OTHER.hprof]

Prints, for the app heap only (zygote/image objects are shared and left out):
  * totals, and the classes with the largest shallow size and instance count
  * live Activity instances (any subclass of android.app.Activity) and their shortest
    strong path from a GC root (Reference.referent is not followed)
  * Bitmaps (width x height, estimated pixel bytes: on Android 8 pixels live in native memory)
  * the objects that retain the most (dominator tree), each with its path from a GC root
  * --paths: the shortest root path of up to 3 instances of each named class
  * --diff: class shallow-size and count changes against a second dump
Only class names, field names and sizes are printed: no strings, numbers or message text.
"""
import argparse, collections, struct, sys

TYPE_SIZE = {2: None, 4: 1, 5: 2, 6: 4, 7: 8, 8: 1, 9: 2, 10: 4, 11: 8}


class Heap:
    def __init__(self, path):
        self.strings = {}
        self.class_name = {}      # class obj id -> name
        self.class_super = {}
        self.class_fields = {}    # class id -> [(name, type)]
        self.class_statics = {}   # class id -> [(name, ref id)]
        self.class_isize = {}
        self.obj_class = {}       # id -> class id (instances) or array marker
        self.obj_size = {}
        self.obj_heap = {}
        self.obj_refs = {}        # id -> [(field label, child id)]
        self.inst_data = {}       # id -> raw field bytes (deferred decode)
        self.roots = []           # (kind, id)
        self.bitmaps = {}
        self.parse(path)
        self.resolve()

    def parse(self, path):
        data = open(path, "rb").read()
        end = data.index(b"\0")
        self.idsize = ids = struct.unpack(">I", data[end + 1:end + 5])[0]
        idfmt = ">I" if ids == 4 else ">Q"
        self.rid = rid = lambda b, o: struct.unpack_from(idfmt, b, o)[0]
        p = end + 13
        n = len(data)
        heap = 0
        while p < n:
            tag = data[p]
            ln = struct.unpack_from(">I", data, p + 5)[0]
            body = p + 9
            p = body + ln
            if tag == 0x01:
                self.strings[rid(data, body)] = data[body + ids:p].decode("utf-8", "replace")
            elif tag == 0x02:
                cid = rid(data, body + 4)
                self.class_name[cid] = rid(data, body + 8 + ids)  # string id, resolved later
            elif tag in (0x0C, 0x1C):
                heap = self.parse_heap(data, body, p, heap)
        for cid, sid in list(self.class_name.items()):
            if isinstance(sid, int):
                self.class_name[cid] = self.strings.get(sid, "?%x" % sid).replace("/", ".")

    def parse_heap(self, d, p, end, heap):
        ids, rid = self.idsize, self.rid
        roots = self.roots
        simple_roots = {0xFF: 0, 0x05: 0, 0x07: 0, 0x89: 0, 0x8A: 0, 0x8B: 0, 0x8C: 0,
                        0x8D: 0, 0x90: 0, 0x01: ids, 0x04: 4, 0x06: 4, 0x02: 8, 0x03: 8,
                        0x08: 8, 0x8E: 8}
        names = {0xFF: "unknown", 0x05: "sticky class", 0x07: "monitor", 0x89: "interned",
                 0x8A: "finalizing", 0x8B: "debugger", 0x8C: "ref cleanup", 0x8D: "vm internal",
                 0x90: "unreachable", 0x01: "jni global", 0x04: "native stack",
                 0x06: "thread block", 0x02: "jni local", 0x03: "java frame",
                 0x08: "thread", 0x8E: "jni monitor"}
        while p < end:
            t = d[p]
            p += 1
            if t in simple_roots:
                if t != 0x90:
                    roots.append((names[t], rid(d, p)))
                p += ids + simple_roots[t]
            elif t == 0xFE:
                heap = rid(d, p + 4)
                heap = self.strings.get(heap, heap)
                p += 4 + ids
            elif t == 0x20:
                cid = rid(d, p)
                sup = rid(d, p + 4 + ids)
                isize = struct.unpack_from(">I", d, p + 4 + 7 * ids)[0]
                q = p + 8 + 7 * ids
                ncp = struct.unpack_from(">H", d, q)[0]; q += 2
                for _ in range(ncp):
                    ty = d[q + 2]; q += 3
                    q += ids if ty == 2 else TYPE_SIZE[ty]
                nst = struct.unpack_from(">H", d, q)[0]; q += 2
                statics = []
                for _ in range(nst):
                    nm = rid(d, q); ty = d[q + ids]; q += ids + 1
                    if ty == 2:
                        v = rid(d, q)
                        if v:
                            statics.append((nm, v))
                        q += ids
                    else:
                        q += TYPE_SIZE[ty]
                nf = struct.unpack_from(">H", d, q)[0]; q += 2
                fields = []
                for _ in range(nf):
                    fields.append((rid(d, q), d[q + ids])); q += ids + 1
                p = q
                self.class_super[cid] = sup
                self.class_fields[cid] = fields
                self.class_statics[cid] = statics
                self.class_isize[cid] = isize
                self.obj_class[cid] = ("class", cid)
                self.obj_size[cid] = 0
                self.obj_heap[cid] = heap
            elif t == 0x21:
                oid = rid(d, p)
                cid = rid(d, p + 4 + ids)
                ln = struct.unpack_from(">I", d, p + 4 + 2 * ids)[0]
                q = p + 8 + 2 * ids
                self.obj_class[oid] = cid
                self.obj_size[oid] = ln
                self.obj_heap[oid] = heap
                self.inst_data[oid] = d[q:q + ln]
                p = q + ln
            elif t == 0x22:
                oid = rid(d, p)
                cnt = struct.unpack_from(">I", d, p + 4 + ids)[0]
                acid = rid(d, p + 8 + ids)
                q = p + 8 + 2 * ids
                refs = []
                for i in range(cnt):
                    v = rid(d, q + i * ids)
                    if v:
                        refs.append(("[]", v))
                self.obj_class[oid] = acid
                self.obj_size[oid] = cnt * ids
                self.obj_heap[oid] = heap
                self.obj_refs[oid] = refs
                p = q + cnt * ids
            elif t in (0x23, 0xC3):
                oid = rid(d, p)
                cnt = struct.unpack_from(">I", d, p + 4 + ids)[0]
                ty = d[p + 8 + ids]
                self.obj_class[oid] = ("prim", ty)
                self.obj_size[oid] = cnt * TYPE_SIZE[ty]
                self.obj_heap[oid] = heap
                p += 9 + ids + (cnt * TYPE_SIZE[ty] if t == 0x23 else 0)
            else:
                raise SystemExit("unknown heap tag 0x%x at %d" % (t, p - 1))
        return heap

    def name(self, oid):
        c = self.obj_class.get(oid)
        if c is None:
            return "?"
        if isinstance(c, tuple):
            if c[0] == "class":
                return "class " + self.class_name.get(c[1], "?")
            return {4: "boolean[]", 5: "char[]", 6: "float[]", 7: "double[]", 8: "byte[]",
                    9: "short[]", 10: "int[]", 11: "long[]"}[c[1]]
        return self.class_name.get(c, "?")

    def chain(self, cid):
        while cid:
            yield cid
            cid = self.class_super.get(cid, 0)

    def is_a(self, cid, cname):
        return any(self.class_name.get(c) == cname for c in self.chain(cid))

    def resolve(self):
        ids = self.idsize
        fmt = {1: ">b", 2: ">h", 4: ">i", 8: ">q"}
        layout = {}
        ref_cls = {c for c, nm in self.class_name.items() if nm == "java.lang.ref.Reference"}
        for oid, raw in self.inst_data.items():
            cid = self.obj_class[oid]
            lay = layout.get(cid)
            if lay is None:
                lay, off, ints = [], 0, []
                for c in self.chain(cid):
                    cname = self.class_name.get(c, "")
                    for nm, ty in self.class_fields.get(c, []):
                        fname = self.strings.get(nm, "?")
                        sz = ids if ty == 2 else TYPE_SIZE[ty]
                        if ty == 2 and not (c in ref_cls and fname == "referent"):
                            lay.append((off, fname))
                        elif ty == 10:
                            ints.append((off, cname + "." + fname))
                        off += sz
                lay = (lay, ints)
                layout[cid] = lay
            refs = []
            for off, fname in lay[0]:
                v = self.rid(raw, off)
                if v:
                    refs.append((fname, v))
            self.obj_refs[oid] = refs
            if lay[1] and self.class_name.get(cid) == "android.graphics.Bitmap":
                vals = {k: struct.unpack_from(">i", raw, o)[0] for o, k in lay[1]}
                w = vals.get("android.graphics.Bitmap.mWidth", 0)
                h = vals.get("android.graphics.Bitmap.mHeight", 0)
                self.bitmaps[oid] = (w, h, w * h * 4)
        self.inst_data = None
        for cid, statics in self.class_statics.items():
            self.obj_refs[cid] = [(self.strings.get(nm, "?"), v) for nm, v in statics]
        # classes are referenced by their instances
        for oid, c in self.obj_class.items():
            if isinstance(c, int) and c in self.obj_class:
                self.obj_refs.setdefault(oid, []).append(("<class>", c))

    def app(self, oid):
        h = self.obj_heap.get(oid)
        return h not in ("zygote", "image")

    def weight(self, oid):
        if not self.app(oid):
            return 0
        return self.obj_size.get(oid, 0) + self.bitmaps.get(oid, (0, 0, 0))[2]


def bfs(heap):
    parent = {}
    q = collections.deque()
    for kind, oid in heap.roots:
        if oid in heap.obj_class and oid not in parent:
            parent[oid] = (None, "root:" + kind)
            q.append(oid)
    while q:
        o = q.popleft()
        for f, c in heap.obj_refs.get(o, ()):
            if c not in parent and c in heap.obj_class:
                parent[c] = (o, f)
                q.append(c)
    return parent


def path(heap, parent, oid, limit=14):
    steps = []
    while oid is not None and len(steps) < limit:
        p, f = parent[oid]
        steps.append("%s" % heap.name(oid) if p is None else "%s .%s" % (heap.name(oid), f))
        if p is None:
            steps.append(f)
        oid = p
    return " <- ".join(steps)


def dominators(heap, parent):
    nodes = list(parent)
    idx = {o: i + 1 for i, o in enumerate(nodes)}
    n = len(nodes) + 1
    succ = [[] for _ in range(n)]
    for kind, oid in heap.roots:
        if oid in idx:
            succ[0].append(idx[oid])
    for o in nodes:
        i = idx[o]
        succ[i] = [idx[c] for _, c in heap.obj_refs.get(o, ()) if c in idx]
    order, seen, st = [], [False] * n, [(0, 0)]
    seen[0] = True
    while st:
        v, k = st.pop()
        if k < len(succ[v]):
            st.append((v, k + 1))
            w = succ[v][k]
            if not seen[w]:
                seen[w] = True
                st.append((w, 0))
        else:
            order.append(v)
    rpo = order[::-1]
    num = [0] * n
    for i, v in enumerate(rpo):
        num[v] = i
    preds = [[] for _ in range(n)]
    for v in range(n):
        for w in succ[v]:
            preds[w].append(v)
    idom = [-1] * n
    idom[0] = 0
    changed = True
    while changed:
        changed = False
        for v in rpo[1:]:
            new = -1
            for p in preds[v]:
                if idom[p] == -1:
                    continue
                if new == -1:
                    new = p
                    continue
                a, b = p, new
                while a != b:
                    while num[a] > num[b]:
                        a = idom[a]
                    while num[b] > num[a]:
                        b = idom[b]
                new = a
            if idom[v] != new:
                idom[v] = new
                changed = True
    retained = [0] * n
    for i, o in enumerate(nodes):
        retained[i + 1] = heap.weight(o)
    for v in reversed(rpo):
        if v:
            retained[idom[v]] += retained[v]
    return {o: retained[idx[o]] for o in nodes}, {o: (nodes[idom[idx[o]] - 1] if idom[idx[o]] > 0 else None) for o in nodes}


def histogram(heap, live):
    sizes, counts = collections.Counter(), collections.Counter()
    for o in live:
        if heap.app(o) and not isinstance(heap.obj_class.get(o), tuple) or (
                heap.app(o) and heap.obj_class.get(o, ("",))[0] == "prim"):
            nm = heap.name(o)
            sizes[nm] += heap.weight(o)
            counts[nm] += 1
    return sizes, counts


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dump")
    ap.add_argument("--top", type=int, default=25)
    ap.add_argument("--paths", nargs="*", default=[])
    ap.add_argument("--diff")
    a = ap.parse_args()
    h = Heap(a.dump)
    parent = bfs(h)
    sizes, counts = histogram(h, parent)
    print("app heap: %d reachable objects, %d KB (incl. estimated bitmap pixels)" % (
        sum(counts.values()), sum(sizes.values()) // 1024))
    print("\nlargest classes (shallow KB, count):")
    for nm, s in sizes.most_common(a.top):
        print("  %8.1f  %7d  %s" % (s / 1024, counts[nm], nm))
    acts = [o for o in parent if isinstance(h.obj_class.get(o), int)
            and h.is_a(h.obj_class[o], "android.app.Activity")]
    print("\nlive activities: %d" % len(acts))
    for o in acts:
        print("  " + path(h, parent, o))
    bms = sorted((b for b in h.bitmaps if b in parent), key=lambda b: -h.bitmaps[b][2])
    print("\nbitmaps: %d, %d KB estimated pixels" % (len(bms), sum(h.bitmaps[b][2] for b in bms) // 1024))
    for b in bms[:12]:
        w, hh, by = h.bitmaps[b]
        print("  %dx%d %d KB  %s" % (w, hh, by // 1024, path(h, parent, b, 8)))
    ret, idom = dominators(h, parent)
    print("\nlargest retainers (retained KB, excluding classes' own statics of the framework):")
    shown = 0
    for o, r in sorted(ret.items(), key=lambda kv: -kv[1]):
        nm = h.name(o)
        if nm.startswith("class java.") or nm.startswith("class android.") or nm.startswith("class dalvik."):
            continue
        if isinstance(h.obj_class.get(o), tuple) and h.obj_class[o][0] == "prim":
            continue
        print("  %8.1f  %s\n            %s" % (r / 1024, nm, path(h, parent, o, 7)))
        shown += 1
        if shown >= a.top:
            break
    for cname in a.paths:
        insts = [o for o in parent if h.name(o) == cname][:3]
        print("\n%s: %d shown" % (cname, len(insts)))
        for o in insts:
            print("  retained %.1f KB: %s" % (ret.get(o, 0) / 1024, path(h, parent, o)))
    if a.diff:
        h2 = Heap(a.diff)
        s2, c2 = histogram(h2, bfs(h2))
        print("\nchange vs %s (KB, count):" % a.diff)
        delta = {k: sizes.get(k, 0) - s2.get(k, 0) for k in set(sizes) | set(s2)}
        for k, v in sorted(delta.items(), key=lambda kv: -abs(kv[1]))[:a.top]:
            print("  %+8.1f  %+6d  %s" % (v / 1024, counts.get(k, 0) - c2.get(k, 0), k))


if __name__ == "__main__":
    main()
