#!/usr/bin/env bash
# Build a headless JSFX host so the plugin can be run, measured and rendered
# without REAPER. Uses ysfx (the JSFX engine from the ysfx/Carla projects,
# which embeds the same EEL2 JIT as REAPER).
#
#   tools/build_host.sh          -> tools/build/render, tools/build/inspect, tools/build/gui
#
# The gui tool runs @gfx and needs the graphics build (freetype and fontconfig on Linux).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
B="$HERE/build"
mkdir -p "$B"
YSFX_COMMIT=5c3452fee62583aa3d1b7e877d0c758c4024af89   # the one the Mac plugin is built with (plugin/build.sh)
JOBS="$(sysctl -n hw.ncpu 2>/dev/null || nproc 2>/dev/null || echo 2)"
if [ ! -d "$B/ysfx" ]; then
  mkdir -p "$B/ysfx"
  git -C "$B/ysfx" init -q
  git -C "$B/ysfx" remote add origin https://github.com/JoepVanlier/ysfx
  git -C "$B/ysfx" fetch -q --depth 1 origin "$YSFX_COMMIT"
  git -C "$B/ysfx" checkout -q FETCH_HEAD
  git -C "$B/ysfx" submodule update -q --init --recursive --depth 1
fi
cmake -S "$B/ysfx" -B "$B/ysfx/build" -DCMAKE_BUILD_TYPE=Release -DYSFX_PLUGIN=OFF -DYSFX_GFX=OFF > "$B/cmake.log"
cmake --build "$B/ysfx/build" -j"$JOBS" > "$B/build.log"
LIBS=$(find "$B/ysfx/build" -name "*.a" ! -name libysfx.a)
for t in render inspect; do
  g++ -O2 -std=c++17 -I"$B/ysfx/include" "$HERE/$t.cpp" "$B/ysfx/build/libysfx.a" $LIBS -lpthread -ldl -o "$B/$t"
done
cmake -S "$B/ysfx" -B "$B/ysfx/build-gfx" -DCMAKE_BUILD_TYPE=Release -DYSFX_PLUGIN=OFF -DYSFX_GFX=ON > "$B/cmake-gfx.log"
cmake --build "$B/ysfx/build-gfx" -j"$JOBS" > "$B/build-gfx.log"
if [ "$(uname)" = Darwin ]; then    # macOS draws text itself
  GFXLIBS="$(find "$B/ysfx/build-gfx" -name '*.a' ! -name libysfx.a) -framework Cocoa -framework Carbon -framework Metal -framework QuartzCore"
else
  GFXLIBS="-lfreetype -lfontconfig"
fi
g++ -O2 -std=c++17 -I"$B/ysfx/include" "$HERE/gui.cpp" "$B/ysfx/build-gfx/libysfx.a" $GFXLIBS -lpthread -ldl -o "$B/gui"
echo "built: $B/render $B/inspect $B/gui"
