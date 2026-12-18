#!/bin/bash
# Ngate (NINE HANDS | DSP) - compilation locale macOS (binaire universel Apple Silicon + Intel)
# Prerequis : Xcode (ou Command Line Tools), CMake 3.22+, Git
set -e
cd "$(dirname "$0")"
EXTRA=""; [ -n "$JUCE_DIR" ] && EXTRA="-DJUCE_DIR=$JUCE_DIR"
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release $EXTRA
cmake --build build --config Release --target Ngate_VST3 --parallel
echo "Done : build/Ngate_artefacts/Release/VST3/Ngate.vst3"
echo "Copiez-le dans ~/Library/Audio/Plug-Ins/VST3/"
