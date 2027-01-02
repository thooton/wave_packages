#!/bin/sh
# The rules about money, on a plain JVM: the real data classes against a
# stand-in for Tesla's servers (stubs/), and a sealed card opened again with
# a key made for the purpose. Nothing here reaches the network.
# Needs Android's org.json as a jar (com.vaadin.external.google:android-json).
# Charge has no host-test module; run this by hand:
#   sh tests/billing/run.sh path/to/android-json.jar
set -e
json=${1:?usage: run.sh path/to/android-json.jar}
here=$(cd "$(dirname "$0")" && pwd)
data="$here/../../app/src/main/java/com/teslacharge/xp3/data"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
javac -nowarn -d "$out" -cp "$json" \
    $(find "$data" -name '*.java' ! -name HttpJson.java) \
    $(find "$here/stubs" "$here/../tokenstore/stubs/android" -name '*.java')
java -cp "$out:$json" com.teslacharge.xp3.data.BillingHarness
