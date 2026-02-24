#!/bin/bash
# Capture sysdash demo output

cd /home/opc/sysdash
timeout 0.5 ./target/release/sysdash 2>&1 > /tmp/sysdash_output.txt 2>&1 || true
