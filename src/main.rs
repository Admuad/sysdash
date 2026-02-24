use chrono::Local;
use colored::*;
use crossterm::{
    cursor,
    event::{self, Event, KeyCode},
    execute,
    terminal::{self},
};
use std::{io, time::Duration};
use sysinfo::System;

struct SystemStats {
    cpu_usage: f32,
    memory_used: u64,
    memory_total: u64,
    memory_percent: f32,
    uptime: u64,
}

impl SystemStats {
    fn new(sys: &System) -> Self {
        let memory_used = sys.used_memory();
        let memory_total = sys.total_memory();
        let memory_percent = (memory_used as f32 / memory_total as f32) * 100.0;

        // Calculate CPU usage from global CPU info
        let cpus = sys.cpus();
        let total_usage: f32 = cpus.iter().map(|cpu| cpu.cpu_usage()).sum();
        let cpu_usage = if cpus.is_empty() { 0.0 } else { total_usage / cpus.len() as f32 };

        SystemStats {
            cpu_usage,
            memory_used,
            memory_total,
            memory_percent,
            uptime: 0, // uptime not available in sysinfo 0.30 without SystemExt
        }
    }
}

fn format_bytes(bytes: u64) -> String {
    const GB: u64 = 1024 * 1024 * 1024;
    const MB: u64 = 1024 * 1024;

    if bytes >= GB {
        format!("{:.2} GB", bytes as f64 / GB as f64)
    } else if bytes >= MB {
        format!("{:.2} MB", bytes as f64 / MB as f64)
    } else {
        format!("{} KB", bytes / 1024)
    }
}

fn format_uptime(seconds: u64) -> String {
    let hours = seconds / 3600;
    let minutes = (seconds % 3600) / 60;
    let secs = seconds % 60;
    format!("{}h {}m {}s", hours, minutes, secs)
}

fn draw_bar(percentage: f32, width: usize, color: &'static str) -> String {
    let filled = (percentage / 100.0 * width as f32) as usize;
    let empty = width - filled;
    let bar = "█".repeat(filled);
    let space = "░".repeat(empty);

    match color {
        "green" => format!("{}{}", bar.bright_green(), space.dimmed()),
        "blue" => format!("{}{}", bar.bright_blue(), space.dimmed()),
        "yellow" => format!("{}{}", bar.bright_yellow(), space.dimmed()),
        "red" => format!("{}{}", bar.bright_red(), space.dimmed()),
        _ => format!("{}{}", bar.white(), space.dimmed()),
    }
}

fn draw_dashboard(stats: &SystemStats, process_count: usize) {
    execute!(io::stdout(), cursor::MoveTo(0, 0)).unwrap();

    let width = 40;
    let time = Local::now().format("%Y-%m-%d %H:%M:%S");

    // Header
    println!("┌{}┐", "─".repeat(width));
    println!("│{}│", " ".repeat(width));
    println!(
        "│{}{}{}│",
        " ".repeat((width - 12) / 2),
        "SYSDASH".bright_green().bold(),
        " ".repeat((width - 12) / 2)
    );
    println!("│{}{}{}│", " ".repeat((width - 19) / 2), time.to_string().dimmed(), " ".repeat((width - 19) / 2));
    println!("│{}│", " ".repeat(width));
    println!("└{}┐", "─".repeat(width));

    // CPU Section
    println!(" │");
    println!(" │ {}", "CPU USAGE".bright_white().bold());
    println!(" │");
    println!(" │  {} {}%", draw_bar(stats.cpu_usage, width - 8, "green"), stats.cpu_usage.to_string().bright_green());
    println!(" │");

    // Memory Section
    println!(" │");
    println!(" │ {}", "MEMORY USAGE".bright_white().bold());
    println!(" │");
    println!(" │  {} {}%",
             draw_bar(stats.memory_percent, width - 8, "blue"),
             stats.memory_percent.to_string().bright_blue());
    println!(" │  {} / {}",
             format_bytes(stats.memory_used).bright_cyan(),
             format_bytes(stats.memory_total).bright_cyan());
    println!(" │");

    // System Info
    println!(" │");
    println!(" │ {}", "SYSTEM INFO".bright_white().bold());
    println!(" │");
    println!(" │  Running Processes: {}", process_count.to_string().bright_white());
    println!(" │  Current Time: {}", Local::now().format("%H:%M:%S").to_string().bright_white());
    println!(" │");

    // Footer
    println!(" └{}┘", "─".repeat(width));
    println!();
    println!("  Press {} to quit", "q".bright_white().bold());
    println!("  Press {} to refresh", "r".bright_white().bold());
}

fn main() -> Result<(), Box<dyn std::error::Error>> {
    terminal::enable_raw_mode()?;
    execute!(io::stdout(), terminal::EnterAlternateScreen)?;

    let mut sys = System::new_all();
    let mut running = true;

    while running {
        sys.refresh_all();
        let stats = SystemStats::new(&sys);
        let process_count = sys.processes().len();

        draw_dashboard(&stats, process_count);

        // Wait for key press with timeout
        if event::poll(Duration::from_millis(1000))? {
            if let Event::Key(key) = event::read()? {
                match key.code {
                    KeyCode::Char('q') => running = false,
                    KeyCode::Char('r') => {
                        sys.refresh_all();
                    }
                    KeyCode::Esc => running = false,
                    _ => {}
                }
            }
        }
    }

    // Cleanup
    execute!(
        io::stdout(),
        terminal::LeaveAlternateScreen,
        cursor::Show
    )?;
    terminal::disable_raw_mode()?;

    println!("{}", "\n✓ System Monitor Stopped".bright_green());
    println!("{}", "  Thanks for using SysDash!".bright_white());

    Ok(())
}
