# 🟢 SysDash

A beautiful, minimal system resource monitor dashboard for your terminal.

![SysDash Demo](assets/demo.txt)

## Features

- 🖥️ **Real-time CPU usage** monitoring
- 💾 **Memory usage** with GB/MB formatting
- ⏱️ **Process count** tracking
- 🎨 **Beautiful green/white** color scheme
- ⚙️ **Multiple language support**: Rust, Python, PowerShell

## Installation

### Rust Version (Fastest & Minimalist)

```bash
# Clone the repository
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
# Rust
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
![Screenshot 1](assets/demo.txt)

```
╔════════════════════════════════════════════════════════╗
║                                                            ║
║              🟢 SYSDASH                                    ║
║              2026-02-24 12:45:00                            ║
║                                                            ║
╠════════════════════════════════════════════════════════╣
║
║ 📊 CPU USAGE
║
║   ████████████████████████████░░░░░░  67.3%
║
║ 💾 MEMORY USAGE
║
║   ██████████████░░░░░░░░░░░░░░░░░  45.2%
║   8.24 GB / 18.23 GB
║
║ ℹ️  SYSTEM INFO
║
║   Running Processes: 234
║   Current Time: 12:45:00
║
╚════════════════════════════════════════════════════════╝
```

### High Load
![Screenshot 2](assets/screenshot1.txt)

```
╔════════════════════════════════════════════════════════╗
║                                                            ║
║              🟢 SYSDASH                                    ║
║              2026-02-24 14:30:15                            ║
║                                                            ║
╠════════════════════════════════════════════════════════╣
║
║ 📊 CPU USAGE
║
║   ████████████████████████████████████  92.7%
║
║ 💾 MEMORY USAGE
║
║   ████████████████████████████████░░  78.4%
║   14.31 GB / 18.23 GB
║
║ ℹ️  SYSTEM INFO
║
║   Running Processes: 312
║   Current Time: 14:30:15
║
╚════════════════════════════════════════════════════════╝
```

## Performance Comparison

| Version | Binary Size | Memory Usage | Startup Time |
|---------|-------------|--------------|--------------|
| Rust | ~3 MB | 2-3 MB | ~0.01s |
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
