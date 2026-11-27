# Snow Emulator - Usage Guide

This document explains how to use the Emscripten-compiled Snow emulator in web environments.

## Quick Start

The Snow emulator can be run as a command-line application that uses web APIs for I/O operations:

```bash
./snow \
  --rom /path/to/rom \
  --disk /path/to/disk.img \
  --gestalt-id 6 \
  --ram-size 4194304
```

## Command Line Options

### Basic Required Parameters

- `--rom <file>`: Path to the ROM file (required)
- `--disk <file>`: Path to SCSI disk image (can be repeated)
- `--gestalt-id <id>`: Mac model identifier (required)
  - 1: Early 128K
  - 2: Early 512K  
  - 3: Early 512Ke
  - 4: Plus
  - 5: SE
  - 6: Mac II
  - 7: Mac IIx
  - 8: Mac IIcx
  - 9: SE30
  - 17: Classic

### Memory Configuration

- `--ram-size <bytes>`: RAM size in bytes (default depends on model)
- `--monitor <type>`: Monitor type:
  - RGB12, HiRes14, RGB16, RGB21, PortraitBW

### Disk and Drive Management

- `--floppy <file>`: Floppy disk image (can be repeated, up to 3)
- `--cdrom <file>`: CD-ROM image (can be repeated)
- `--bluescsi-dir <path>`: Directory for BluesCSI shared files
- `--bluescsi-send-dir <path>`: Directory for sending files via BluesCSI

### Special Features

- `--printer-output-dir <path>`: Directory to save printer output
- `--pram <file>`: Path to persistent PRAM file
- `--debug-log`: Enable detailed logging
- `--localtalk`: Enable AppleTalk over LocalTalk
- `--use-mouse-deltas`: Use relative mouse movement

## Emulator Models

The gestalt IDs map to the following Mac models:

| ID | Model         | Notes |
|----|---------------|-------|
| 1  | Early 128K    |      |
| 2  | Early 512K    |      |
| 3  | Early 512Ke   |      |
| 4  | Plus          |      |
| 5  | SE            |      |
| 6  | Mac II        |      |
| 7  | Mac IIx       |      |
| 8  | Mac IIcx      |      |
| 9  | SE30          |      |
| 17 | Classic       |      |

### Model Modifiers

Some models can be modified:
- `--mac-model-modifier FDHD` for Floppy Drive HD models
  - Works with SE and Mac II models

## File Formats Supported

### ROM Files
- Standard Macintosh ROM images in binary format

### Disk Images  
- SCSI disk images (RAW, HFS, etc.)
- Floppy disk images (2MG, DSK)
- CD-ROM images (ISO, CUE/BIN)

### Extra ROMs
- Additional ROMs for extended hardware support:
  - `mac-ii-display-card.rom`
  - `mac-ii-display-card-8-24.rom` 
  - `se30-video.rom`
  - `extension.rom`

## Browser Compatibility

The web version is compatible with modern browsers that support:
- WebAssembly (WASM) 
- Web Audio API
- Canvas rendering
- File System Access API (for disk I/O)

## Performance Considerations

### Memory Usage

The emulator uses:
- RAM size defined by `--ram-size` parameter  
- Additional heap for WASM operations due to Emscripten overhead
- Video buffer for frame display

### Frame Rate Optimization

When using the web version, consider:
- Setting appropriate RAM sizes (4-8MB recommended for most models)
- Using efficient disk image formats (RAW rather than compressed)
- Enabling `--debug-log` temporarily for diagnostics

## Troubleshooting

### Common Issues

1. **Emulator not starting**: Check that ROM file path is correct and accessible
2. **Disk images not loading**: Ensure disk image files exist at specified paths
3. **Audio issues**: May require browser permissions or audio context issues
4. **Canvas rendering problems**: Browser compatibility issues with canvas API

### Debugging Tips

- Use `--debug-log` to see detailed emulator activity
- Check browser console for JavaScript errors  
- Verify ROM file integrity and format
- Confirm disk image formats are supported

## Integration with Infinite Mac  

When used within the Infinite Mac ecosystem:
- Uses Infinite Mac's zone relay for LocalTalk networking features  
- Leverages worker thread APIs for better performance
- Integrates with Infinite Mac's storage subsystem