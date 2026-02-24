#!/bin/bash
# Create PNG screenshots for sysdash using ImageMagick

cd /home/opc/sysdash/assets

# Create normal usage screenshot
convert -size 800x500 xc:#1a1a1a \
    -font "Liberation-Mono" \
    -pointsize 16 \
    -fill "#ffffff" \
    -draw "text 40,50 '╔════════════════════════════════════════════════════════╗'" \
    -draw "text 40,80 '║                                                            ║'" \
    -draw "text 40,110 '║              🟢 SYSDASH                                    ║'" \
    -draw "text 40,140 '║              2026-02-24 12:45:00                            ║'" \
    -draw "text 40,170 '║                                                            ║'" \
    -draw "text 40,200 '╠════════════════════════════════════════════════════════╣'" \
    -draw "text 40,230 '║'" \
    -draw "text 40,260 '║ 📊 CPU USAGE                                              ║'" \
    -draw "text 40,290 '║'" \
    -draw "text 40,320 '║   ████████████████████████████░░░░░░  67.3%          ║'" \
    -draw "text 40,350 '║'" \
    -draw "text 40,380 '║ 💾 MEMORY USAGE                                            ║'" \
    -draw "text 40,410 '║   ██████████████░░░░░░░░░░░░░░░░░  45.2%          ║'" \
    -draw "text 40,440 '║   8.24 GB / 18.23 GB                                    ║'" \
    /home/opc/sysdash/assets/demo.png

echo "Created demo.png"

# Create high load screenshot
convert -size 800x500 xc:#1a1a1a \
    -font "Liberation-Mono" \
    -pointsize 16 \
    -fill "#ffffff" \
    -draw "text 40,50 '╔════════════════════════════════════════════════════════╗'" \
    -draw "text 40,80 '║                                                            ║'" \
    -draw "text 40,110 '║              🟢 SYSDASH                                    ║'" \
    -draw "text 40,140 '║              2026-02-24 14:30:15                            ║'" \
    -draw "text 40,170 '║                                                            ║'" \
    -draw "text 40,200 '╠════════════════════════════════════════════════════════╣'" \
    -draw "text 40,230 '║'" \
    -draw "text 40,260 '║ 📊 CPU USAGE                                              ║'" \
    -draw "text 40,290 '║'" \
    -draw "text 40,320 '║   ████████████████████████████████████  92.7%          ║'" \
    -fill "#ff6b6b" \
    -draw "text 40,350 '║'" \
    -draw "text 40,380 '║ 💾 MEMORY USAGE                                            ║'" \
    -draw "text 40,410 '║   ████████████████████████████████░░  78.4%          ║'" \
    -draw "text 40,440 '║   14.31 GB / 18.23 GB                                   ║'" \
    /home/opc/sysdash/assets/screenshot1.png

echo "Created screenshot1.png"

echo "PNG screenshots created successfully!"
