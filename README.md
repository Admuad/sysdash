# 🟢 SysDash

A beautiful, minimal system resource monitor dashboard for your terminal.

![SysDash Demo](assets/demo.png)

## Features

- 🖥️ **Real-time CPU usage** monitoring
- 💾 **Memory usage** with GB/MB formatting
- ⏱️ **Process count** tracking
- 🎨 **Beautiful green/white** color scheme
- ⚙️ **Multiple language support**: Rust, Python, PowerShell
- 💾 **Windows .exe included** - No installation required!

## Installation

### Windows (Recommended) - .exe Included

Just download and run! No installation needed.

1. Download `assets/sysdash.exe`
2. Double-click to run
3. Press `q` to quit

**File Size:** ~4.7 MB  
**Memory Usage:** 2-3 MB  
**Works on:** Windows 10/11

### Rust Version (Build from source)

```bash
# Clone repository
git clone https://github.com/Admuad/sysdash
cd sysdash

# Build and run
cargo run --release

# The binary is at target/release/sysdash (~3MB)
# Memory usage: ~2-3 MB
```

### Python Version (Easy to modify)

```bash
cd sysdash/python
pip install psutil colorama
python sysdash.py
```

### PowerShell Version (Windows native)

```powershell
cd sysdash/powershell
.\sysdash.ps1
```

## Usage

```bash
# Windows
.\sysdash.exe

# Rust (Linux/Mac)
./target/release/sysdash

# Python
python python/sysdash.py

# PowerShell
.\powershell\sysdash.ps1

# Controls
q - Quit
r - Refresh
Esc - Quit
```

## Screenshots

### Normal Usage
![Screenshot 1](assets/demo.png)

CPU: 67.3% • Memory: 45.2% (8.24 GB / 18.23 GB)

### High Load
![Screenshot 2](assets/screenshot1.png)

CPU: 92.7% • Memory: 78.4% (14.31 GB / 18.23 GB)

## Performance Comparison

| Version | Binary Size | Memory Usage | Startup Time |
|---------|-------------|--------------|--------------|
| Rust (Linux/Mac) | ~3 MB | 2-3 MB | ~0.01s |
| Rust (Windows .exe) | ~4.7 MB | 2-3 MB | ~0.01s |
| Python | N/A | ~15 MB | ~0.1s |
| PowerShell | N/A | ~20 MB | ~0.2s |

## Built With

### Rust Version
- Rust
- sysinfo - System information library
- crossterm - Cross-platform terminal handling
- colored - Terminal colors

### Python Version
- Python 3.7+
- psutil - System and process utilities
- colorama - Cross-platform colored terminal text

### PowerShell Version
- PowerShell 5.1+
- Native Windows APIs

## License

MIT

---

Made with 💚 by [Admuad](https://github.com/Admuad)
