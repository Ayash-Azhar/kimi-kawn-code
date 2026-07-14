#!/usr/bin/env python3
"""
Kimi Context Monitor

Shows live context usage for the most recent Kimi Code CLI session
as a progress bar / "battery" display.

Usage:
    python kimi-context-monitor.py           # one-shot snapshot
    python kimi-context-monitor.py --watch   # update every 2 seconds
    python kimi-context-monitor.py --session <session-path>  # specific session
"""

import json
import sys
import time
import os
import argparse
from pathlib import Path
from datetime import datetime

# Ensure UTF-8 output on Windows terminals
if hasattr(sys.stdout, "reconfigure"):
    sys.stdout.reconfigure(encoding="utf-8")
if hasattr(sys.stderr, "reconfigure"):
    sys.stderr.reconfigure(encoding="utf-8")


def get_sessions_dir():
    """Return the Kimi sessions directory."""
    home = Path.home()
    return home / ".kimi" / "sessions"


def find_latest_session():
    """Find the most recently active Kimi session."""
    sessions_dir = get_sessions_dir()
    if not sessions_dir.exists():
        return None

    latest_session = None
    latest_mtime = 0

    for work_dir_hash in sessions_dir.iterdir():
        if not work_dir_hash.is_dir():
            continue
        for session_id in work_dir_hash.iterdir():
            if not session_id.is_dir():
                continue
            wire_file = session_id / "wire.jsonl"
            if wire_file.exists():
                mtime = wire_file.stat().st_mtime
                if mtime > latest_mtime:
                    latest_mtime = mtime
                    latest_session = session_id

    return latest_session


def parse_latest_status(wire_file):
    """Read the latest StatusUpdate from wire.jsonl."""
    latest_status = None
    try:
        with open(wire_file, "r", encoding="utf-8") as f:
            for line in f:
                line = line.strip()
                if not line:
                    continue
                try:
                    data = json.loads(line)
                    msg = data.get("message", {})
                    if msg.get("type") == "StatusUpdate":
                        latest_status = msg.get("payload", {})
                except json.JSONDecodeError:
                    continue
    except (FileNotFoundError, PermissionError):
        return None
    return latest_status


def format_bar(percentage, width=30):
    """Create an ASCII progress bar."""
    filled = int(width * min(percentage, 1.0))
    empty = width - filled
    return "█" * filled + "░" * empty


def format_number(n):
    """Format a number with commas."""
    try:
        return f"{int(n):,}"
    except (ValueError, TypeError):
        return str(n)


def display_status(status, session_path):
    """Print the context usage display."""
    if not status:
        print("No status update found in the latest session.")
        return

    context_usage = status.get("context_usage", 0) or 0
    context_tokens = status.get("context_tokens", 0) or 0
    max_context_tokens = status.get("max_context_tokens", 1) or 1
    token_usage = status.get("token_usage", {})

    percentage = context_usage * 100
    bar = format_bar(context_usage)

    # Determine status emoji/label
    if percentage < 50:
        status_label = "Healthy"
        status_emoji = "🟢"
    elif percentage < 80:
        status_label = "Moderate"
        status_emoji = "🟡"
    else:
        status_label = "High - compact soon"
        status_emoji = "🔴"

    # Clear screen in watch mode for cleaner display
    if sys.stdout.isatty():
        os.system("cls" if os.name == "nt" else "clear")

    print("=" * 64)
    print("  🧠 Kimi Code CLI — Context Monitor")
    print("=" * 64)
    print(f"  Session: {session_path}")
    print(f"  Updated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("")
    print(f"  Context Battery: {percentage:.1f}%")
    print(f"  [{bar}]")
    print(f"  Tokens: {format_number(context_tokens)} / {format_number(max_context_tokens)}")
    print("")
    print("  Token Breakdown:")
    print(f"    Input (other):        {format_number(token_usage.get('input_other', 0))}")
    print(f"    Input cache read:     {format_number(token_usage.get('input_cache_read', 0))}")
    print(f"    Input cache creation: {format_number(token_usage.get('input_cache_creation', 0))}")
    print(f"    Output:               {format_number(token_usage.get('output', 0))}")
    print("")
    print(f"  Status: {status_emoji} {status_label}")
    print("=" * 64)

    if percentage >= 80:
        print("  Tip: Use /compact inside KimiCode to reduce context size.")


def main():
    parser = argparse.ArgumentParser(
        description="Monitor Kimi Code CLI context usage."
    )
    parser.add_argument(
        "--watch", "-w",
        action="store_true",
        help="Update the display every 2 seconds."
    )
    parser.add_argument(
        "--session", "-s",
        type=str,
        default=None,
        help="Path to a specific Kimi session directory."
    )
    parser.add_argument(
        "--interval",
        type=float,
        default=2.0,
        help="Update interval in seconds (default: 2)."
    )
    args = parser.parse_args()

    while True:
        if args.session:
            session_path = Path(args.session)
        else:
            session_path = find_latest_session()

        if not session_path:
            print("No Kimi sessions found. Start a Kimi session first.")
            if args.watch:
                time.sleep(args.interval)
                continue
            return 1

        wire_file = session_path / "wire.jsonl"
        status = parse_latest_status(wire_file)
        display_status(status, session_path)

        if not args.watch:
            break

        time.sleep(args.interval)

    return 0


if __name__ == "__main__":
    sys.exit(main())
