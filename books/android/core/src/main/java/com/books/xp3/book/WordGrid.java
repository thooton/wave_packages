package com.books.xp3.book;

import java.util.ArrayList;
import java.util.List;

/**
 * The words of one page as the word cursor moves over them: rows of cells,
 * left to right, with where each is on the screen.
 *
 * Left and Right follow the text, from the end of a row to the start of the
 * next. Up and Down go to the nearest word of the next row, keeping to the
 * column the cursor set out from. The page is as far as either goes: at its
 * ends they stop or, asked to, come round to the other end.
 */
public final class WordGrid {

    /** One word, or the part of it that starts its row. */
    public static final class Cell {
        public final Word word;
        final float left;
        final float right;

        Cell(Word word, float left, float right) {
            this.word = word;
            this.left = left;
            this.right = right;
        }

        float middle() {
            return (left + right) / 2;
        }
    }

    private static final class Row {
        final float y;
        final List<Cell> cells = new ArrayList<Cell>();

        Row(float y) {
            this.y = y;
        }
    }

    private final List<Row> rows = new ArrayList<Row>();
    private int row;
    private int column;
    /** The column Up and Down keep to. */
    private float x;

    /** Adds a word to the row at height `y`; rows come top to bottom, words left to right. */
    public void add(Word word, float left, float right, float y) {
        Row last = rows.isEmpty() ? null : rows.get(rows.size() - 1);
        if (last == null || last.y != y) {
            last = new Row(y);
            rows.add(last);
        }
        last.cells.add(new Cell(word, left, right));
    }

    public boolean isEmpty() {
        return rows.isEmpty();
    }

    /** The word the cursor is on, or null on a page without words. */
    public Word word() {
        return rows.isEmpty() ? null : rows.get(row).cells.get(column).word;
    }

    /** Puts the cursor on the page's first word. */
    public void toStart() {
        at(0, 0);
    }

    /** Puts the cursor on the word starting at `start`; false if the page doesn't have it. */
    public boolean toWord(int start) {
        for (int r = 0; r < rows.size(); r++) {
            List<Cell> cells = rows.get(r).cells;
            for (int c = 0; c < cells.size(); c++) {
                if (cells.get(c).word.start == start) {
                    at(r, c);
                    return true;
                }
            }
        }
        return false;
    }

    /** Left (-1) or Right (+1) one word as the text runs; past the page's ends only with `wrap`. False if it stayed. */
    public boolean across(int delta, boolean wrap) {
        if (rows.isEmpty()) return false;
        int to = column + delta;
        if (to >= 0 && to < rows.get(row).cells.size()) {
            at(row, to);
            return true;
        }
        int next = rowAfter(delta, wrap);
        if (next < 0) return false;
        at(next, delta > 0 ? 0 : rows.get(next).cells.size() - 1);
        return true;
    }

    /** Up (-1) or Down (+1) one row; past the page's top or bottom only with `wrap`. False if it stayed. */
    public boolean along(int delta, boolean wrap) {
        int to = rows.isEmpty() ? -1 : rowAfter(delta, wrap);
        if (to < 0) return false;
        List<Cell> cells = rows.get(to).cells;
        int best = 0;
        for (int c = 1; c < cells.size(); c++) {
            if (distance(cells.get(c)) < distance(cells.get(best))) best = c;
        }
        row = to;
        column = best;
        return true;
    }

    /** The row above (-1) or below (+1), the far one at the page's end with `wrap`, or -1. */
    private int rowAfter(int delta, boolean wrap) {
        int to = row + delta;
        if (to >= 0 && to < rows.size()) return to;
        return !wrap ? -1 : delta > 0 ? 0 : rows.size() - 1;
    }

    /** How far the column kept to is from `cell`; 0 inside it. */
    private float distance(Cell cell) {
        return x < cell.left ? cell.left - x : x > cell.right ? x - cell.right : 0;
    }

    private void at(int row, int column) {
        this.row = row;
        this.column = column;
        if (!rows.isEmpty()) x = rows.get(row).cells.get(column).middle();
    }
}
