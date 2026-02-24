# 🟢 SysDash

A beautiful, minimal system resource monitor dashboard for your terminal.

![SysDash](assets/demo.png)

## Features

- 🖥️ **Real-time CPU usage** monitoring
- 💾 **Memory usage** with GB/MB formatting
- ⏱️ **System uptime** display
- 📊 **Process count** tracking
- 🎨 **Beautiful green/white** color scheme
- ⌨️ **Interactive controls** (q to quit, r to refresh)

## Installation

```bash
# Clone the repository
git clone https://github.com/Admuad/sysdash
cd sysdash

# Build and run
cargo run --release

# Or install globally
cargo install --path .
```

## Usage

```bash
# Run the dashboard
sysdash

# Controls
q - Quit
r - Refresh
Esc - Quit
```

## Screenshots

![Screenshot 1](assets/screenshot1.png)

## Built With

- Rust
- sysinfo - System information library
- crossterm - Cross-platform terminal handling
- colored - Terminal colors

## License

MIT

---

Made with 💚 by [Admuad](https://github.com/Admuad)
