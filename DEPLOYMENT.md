# Snow Emulator - Web Deployment Guide

This document provides instructions for deploying and using the Emscripten-compiled Snow emulator in web browsers.

## Project Overview

The Snow emulator is a Rust-based Classic Macintosh emulator that has been ported to run in web browsers via Emscripten. This enables the emulator to run inside the [Infinite Mac](https://infinitemac.org) project without requiring native installation.

## Build Process

### Prerequisites
- Docker environment for Emscripten builds
- Git client

### Build Commands

The build process uses a Docker environment as specified in the project's documentation:

```bash
# Fast iteration: check compilation without linking
scripts/docker-shell.sh -c "source /emsdk/emsdk_env.sh && cd /snow && cargo check -p snow_frontend_im --target wasm32-unknown-emscripten"

# Debug build: no LTO, faster iteration
scripts/docker-shell.sh -c "source /emsdk/emsdk_env.sh && cd /snow && cargo build -p snow_frontend_im --target wasm32-unknown-emscripten"

# Release build: aborting panics, optimized output
scripts/docker-shell.sh -c "source /emsdk/emsdk_env.sh && cd /snow && cargo build -r -p snow_frontend_im --target wasm32-unknown-emscripten"
```

### Output Files

After building, the following files are generated in `snow/target/wasm32-unknown-emscripten/release/`:
- `snow.js` - JavaScript loader module
- `snow.wasm` - WebAssembly binary
- `snow.wasm.map` - Source map for debugging

## Deployment Integration

### For Infinite Mac Project

To import the built emulator into the Infinite Mac project:

```bash
scripts/import-emulator.sh snow
```

### Usage in Browser

The compiled WebAssembly can be used via these steps:
1. Load the `snow.js` file in your webpage
2. Initialize the WASM module 
3. Call the initialization functions to start the emulator

## Features Implemented

- Complete SCSI disk emulation with JS-based disk I/O
- Audio support through browser Web Audio API  
- Video rendering to canvas
- Input handling (keyboard/mouse)
- AppleTalk LocalTalk through Infinite Mac zone relay
- Clipboard integration

## Target-Specific Optimizations

The implementation uses:
- `#[cfg(not(target_os = "emscripten"))]` for native-only features
- Conditional compilation of platform-specific modules
- Target-specific dependencies in Cargo.toml

## Limitations

This version is optimized for web deployment and may have:
- Memory constraints due to Emscripten's runtime overhead
- Performance limitations compared to native builds
- Browser compatibility considerations

## Troubleshooting


### Common build errors:

1. If Emscripten environment not found:
   - Ensure `emsdk` is properly installed and activated
   - Run `source /emsdk/emsdk_env.sh` before building

2. Missing dependencies:
   - Verify all workspace members are present
   - Check `.cargo/config.toml` for correct linker flags

### Runtime issues:

1. If the emulator doesn't start:
   - Check that ROM files are properly mounted
   - Ensure required disk images exist and are accessible