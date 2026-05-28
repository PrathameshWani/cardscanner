#include <emscripten/emscripten.h>
#include <stdio.h>

extern "C" {

// EMSCRIPTEN_KEEPALIVE = export this function to JS
EMSCRIPTEN_KEEPALIVE
int add(int a, int b) {
    return a + b;
}

EMSCRIPTEN_KEEPALIVE
const char* greet() {
    return "Card Scanner WASM is alive!";
}

}
