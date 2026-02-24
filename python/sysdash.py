#!/usr/bin/env python3
"""
SysDash - Python Version
A beautiful system resource monitor dashboard
"""

import psutil
import time
import os
import sys
from datetime import datetime

try:
    from colorama import init, Fore, Style, Back
    init(autoreset=True)
except ImportError:
    print("Installing colorama...")
    os.system("pip install colorama")
    from colorama import init, Fore, Style, Back
    init(autoreset=True)

class SystemStats:
    def __init__(self):
        self.cpu_usage = psutil.cpu_percent(interval=0.1)
        self.memory = psutil.virtual_memory()
        self.memory_used = self.memory.used
        self.memory_total = self.memory.total
        self.memory_percent = self.memory.percent
        self.process_count = len(psutil.pids())
        self.timestamp = datetime.now()

def format_bytes(bytes_val):
    GB = 1024 ** 3
    MB = 1024 ** 2

    if bytes_val >= GB:
        return f"{bytes_val / GB:.2f} GB"
    elif bytes_val >= MB:
        return f"{bytes_val / MB:.2f} MB"
    else:
        return f"{bytes_val / 1024:.2f} KB"

def draw_bar(percentage, width=35):
    filled = int(percentage / 100 * width)
    empty = width - filled
    bar = "█" * filled
    space = "░" * empty

    if percentage < 50:
        return f"{Fore.GREEN}{bar}{Fore.LIGHTBLACK_EX}{space}"
    elif percentage < 75:
        return f"{Fore.YELLOW}{bar}{Fore.LIGHTBLACK_EX}{space}"
    else:
        return f"{Fore.RED}{bar}{Fore.LIGHTBLACK_EX}{space}"

def clear_screen():
    os.system('cls' if os.name == 'nt' else 'clear')

def draw_dashboard(stats):
    width = 45

    print(f"{Fore.LIGHTBLACK_EX}┌{'─' * width}┐")
    print(f"{Fore.LIGHTBLACK_EX}│{' ' * width}│")
    print(f"{Fore.LIGHTBLACK_EX}│{' ' * ((width - 10) // 2)}{Fore.GREEN}{Style.BRIGHT}SYSDASH{Style.RESET_ALL}{' ' * ((width - 10) // 2)}{Fore.LIGHTBLACK_EX}│")
    print(f"{Fore.LIGHTBLACK_EX}│{' ' * ((width - 20) // 2)}{Fore.LIGHTBLACK_EX}{stats.timestamp.strftime('%Y-%m-%d %H:%M:%S')}{' ' * ((width - 20) // 2)}{Fore.LIGHTBLACK_EX}│")
    print(f"{Fore.LIGHTBLACK_EX}│{' ' * width}│")
    print(f"{Fore.LIGHTBLACK_EX}└{'─' * width}┐")

    # CPU Section
    print(f"{Fore.LIGHTBLACK_EX} │")
    print(f"{Fore.LIGHTBLACK_EX} │ {Fore.WHITE}{Style.BRIGHT}CPU USAGE{Style.RESET_ALL}")
    print(f"{Fore.LIGHTBLACK_EX} │")
    print(f"{Fore.LIGHTBLACK_EX} │  {draw_bar(stats.cpu_usage)} {Fore.GREEN}{stats.cpu_usage:.1f}%")
    print(f"{Fore.LIGHTBLACK_EX} │")

    # Memory Section
    print(f"{Fore.LIGHTBLACK_EX} │")
    print(f"{Fore.LIGHTBLACK_EX} │ {Fore.WHITE}{Style.BRIGHT}MEMORY USAGE{Style.RESET_ALL}")
    print(f"{Fore.LIGHTBLACK_EX} │")
    print(f"{Fore.LIGHTBLACK_EX} │  {draw_bar(stats.memory_percent)} {Fore.BLUE}{stats.memory_percent:.1f}%")
    print(f"{Fore.LIGHTBLACK_EX} │  {Fore.CYAN}{format_bytes(stats.memory_used)} / {format_bytes(stats.memory_total)}{Fore.LIGHTBLACK_EX}")
    print(f"{Fore.LIGHTBLACK_EX} │")

    # System Info
    print(f"{Fore.LIGHTBLACK_EX} │")
    print(f"{Fore.LIGHTBLACK_EX} │ {Fore.WHITE}{Style.BRIGHT}SYSTEM INFO{Style.RESET_ALL}")
    print(f"{Fore.LIGHTBLACK_EX} │")
    print(f"{Fore.LIGHTBLACK_EX} │  Running Processes: {Fore.WHITE}{stats.process_count}{Fore.LIGHTBLACK_EX}")
    print(f"{Fore.LIGHTBLACK_EX} │  Current Time: {Fore.WHITE}{stats.timestamp.strftime('%H:%M:%S')}{Fore.LIGHTBLACK_EX}")
    print(f"{Fore.LIGHTBLACK_EX} │")

    # Footer
    print(f"{Fore.LIGHTBLACK_EX} └{'─' * width}┘")
    print()
    print(f"  Press {Fore.WHITE}q{Fore.RESET} to quit")
    print(f"  Press {Fore.WHITE}r{Fore.RESET} to refresh")
    print(f"  Press {Fore.WHITE}Esc{Fore.RESET} to quit")

def main():
    print(f"\n{Fore.GREEN}✓ SysDash Starting...{Fore.RESET}")

    if os.name == 'nt':
        import msvcrt
        def get_key():
            if msvcrt.kbhit():
                return msvcrt.getch().decode('utf-8')
            return None
    else:
        import tty
        import termios
        def get_key():
            if select_input():
                fd = sys.stdin.fileno()
                old_settings = termios.tcgetattr(fd)
                try:
                    tty.setraw(sys.stdin.fileno())
                    ch = sys.stdin.read(1)
                    return ch
                finally:
                    termios.tcsetattr(fd, termios.TCSADRAIN, old_settings)
            return None

        import select
        def select_input():
            return select.select([sys.stdin], [], [], 0)[0] != []

    running = True
    refresh_interval = 1.0

    while running:
        stats = SystemStats()
        clear_screen()
        draw_dashboard(stats)

        # Check for key press
        key = get_key()
        if key:
            if key.lower() == 'q' or key == '\x1b':
                running = False
            elif key.lower() == 'r':
                continue

        time.sleep(refresh_interval)

    print(f"\n{Fore.GREEN}✓ System Monitor Stopped{Fore.RESET}")
    print(f"{Fore.WHITE}  Thanks for using SysDash!{Fore.RESET}")

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print(f"\n{Fore.GREEN}✓ SysDash stopped by user{Fore.RESET}")
    except Exception as e:
        print(f"\n{Fore.RED}Error: {e}{Fore.RESET}")
        sys.exit(1)
