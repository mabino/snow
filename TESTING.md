# Testing the Snow Emulator Web Version

This document describes how to test and run the Emscripten-compiled Snow emulator in development environments.

## Prerequisites

1. Web browser that supports:
   - WebAssembly (WASM)
   - Web Audio API 
   - Canvas APIs
   - File System Access API (for disk access)

2. Build environment:
   - Docker with Emscripten toolchain
   - `cargo` and Rust toolchain

## Testing Environment Setup

### 1. Running the Built Version

The project has already been successfully compiled to WebAssembly. You can test it using:

```bash
# Run a simple file server (you'll need one of these)
./start_test_server.sh
```

This will start a local HTTP server on port 8000, where you can access the HTML test interface.

### 2. Understanding the Build Artifacts

After compilation, you'll find in `target/wasm32-unknown-emscripten/release/`:
- `snow.js` - Main JavaScript module
- `snow.wasm` - The WebAssembly binary  
- `snow.wasm.map` - Source map for debugging

### 3. Web Interface Requirements

The current test interface (`test_web_interface.html`) is a minimal mockup that demonstrates how a real interface would work.

For an actual implementation, you would need to:
1. Load `snow.js` using Emscripten's provided loader
2. Initialize the WASM module with proper configuration
3. Set up canvas element for video output 
4. Configure audio context for sound output
5. Handle file dialogs and disk image access

## Testing Steps

### 1. Basic Verification

```bash
# Verify build was successful  
ls -la target/wasm32-unknown-emscripten/release/snow.*

# Check Emscripten compatibility
file target/wasm32-unknown-emscripten/release/snow.wasm
```

### 2. Local Testing Process

1. Start the HTTP server:
   ```bash
   ./start_test_server.sh
   ```

2. Open browser to `http://localhost:8000/test_web_interface.html`

3. The UI will simulate what a real Snow emulator interface would look like

### 3. Interactive Test Components

The web interface should include:
- File selection for ROM and disk images
- Model selection (Macintosh models)
- RAM configuration controls  
- Start/stop buttons
- Canvas display for emulator output
- Audio output controls
- Status indicators

## Building from Source (if needed)

```bash
# Quick compilation check 
scripts/docker-shell.sh -c "source /emsdk/emsdk_env.sh && cd /snow && cargo check -p snow_frontend_im --target wasm32-unknown-emscripten"

# Full release build  
scripts/docker-shell.sh -c "source /emsdk/emsdk_env.sh && cd /snow && cargo build -r -p snow_frontend_im --target wasm32-unknown-emscripten"
```

## Integration Testing

1. **File System Integration Tests**:
   - Test disk access via browser File API
   - Verify proper error handling for missing files
   - Check disk image formats are supported

2. **Audio Integration Tests**:
   - Verify Web Audio API initialization
   - Test audio output quality and latency
   - Confirm audio device permissions

3. **Video Integration Tests**:
   - Canvas rendering functionality  
   - Frame rate vs performance
   - Resolution support across models

## Troubleshooting

### Common Issues

1. **"WebAssembly not supported"**:
   - Browser must support WebAssembly
   - Ensure you are using a modern browser (Chrome 57+, Firefox 52+, Safari 10.1+)

2. **Files not loading**:
   - Check local server is running
   - Verify file paths in the interface match actual system paths

3. **Performance issues**:
   - Consider RAM size configuration
   - Ensure sufficient system resources (memory, CPU)

### Debugging Tips

- Enable browser developer tools and check console for errors
- Use the source map (`snow.wasm.map`) to debug WASM code
- Monitor network tab to ensure proper loading of assets

## Limitations of Browser Environment

1. **File Access**: Limited compared to native file systems
2. **Performance**: Slower than native due to WASM overhead  
3. **Memory**: Subject to browser memory limits
4. **Input/Output**: Browser sandboxed APIs for keyboard/mouse audio/video

This testing setup provides a development workflow for validating the web port of the Snow emulator's functionality without requiring full system deployment.