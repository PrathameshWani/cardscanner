#!/bin/bash

# Source emscripten every time
source /d/EmscriptenSDK/emsdk/emsdk_env.sh

echo "Compiling C++ → WASM..."

emcc.bat cpp/src/main.cpp \
  -O2 \
  -s WASM=1 \
  -s EXPORTED_FUNCTIONS='["_add","_greet","_malloc","_free"]' \
  -s EXPORTED_RUNTIME_METHODS='["ccall","cwrap","UTF8ToString"]' \
  -s ALLOW_MEMORY_GROWTH=1 \
  -s MODULARIZE=1 \
  -s EXPORT_NAME="CardScannerModule" \
  --bind \
  -o web/wasm/scanner.js

echo "✅ Done! Output: web/wasm/scanner.js + web/wasm/scanner.wasm"
