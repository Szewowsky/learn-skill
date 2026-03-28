#!/usr/bin/env python3
"""
YouTube Search for Learn Skill
Uses yt-dlp to search YouTube and return filtered results with metadata
"""

import argparse
import json
import subprocess
import sys
from datetime import datetime


def search_youtube(topic: str, max_results: int = 10, min_views: int = 1000, min_duration: int = 300) -> list:
    """
    Search YouTube for videos on a topic using yt-dlp

    Args:
        topic: Search query
        max_results: Maximum number of results (default: 10)
        min_views: Minimum view count filter (default: 1000)
        min_duration: Minimum duration in seconds (default: 300 = 5 min)

    Returns:
        List of video dicts with metadata
    """
    search_query = f"ytsearch{max_results * 2}:{topic}"  # fetch 2x to account for filtering

    cmd = [
        "yt-dlp",
        search_query,
        "--flat-playlist",
        "--dump-json",
        "--no-warnings",
        "--quiet",
    ]

    try:
        result = subprocess.run(
            cmd,
            capture_output=True,
            text=True,
            timeout=30
        )

        if result.returncode != 0:
            print(f"yt-dlp error: {result.stderr}", file=sys.stderr)
            return []

        videos = []
        for line in result.stdout.strip().split("\n"):
            if not line.strip():
                continue
            try:
                data = json.loads(line)
                videos.append(data)
            except json.JSONDecodeError:
                continue

        # Filter and enrich
        filtered = []
        for v in videos:
            duration = v.get("duration") or 0
            view_count = v.get("view_count") or 0

            # Skip shorts and low-quality
            if duration < min_duration:
                continue
            if view_count < min_views:
                continue

            video = {
                "title": v.get("title", "Unknown"),
                "url": f"https://www.youtube.com/watch?v={v.get('id', '')}",
                "channel": v.get("channel") or v.get("uploader") or "Unknown",
                "view_count": view_count,
                "duration": duration,
                "duration_formatted": _format_duration(duration),
                "upload_date": _format_date(v.get("upload_date", "")),
                "description": (v.get("description") or "")[:200],
            }
            filtered.append(video)

        # Sort by views descending
        filtered.sort(key=lambda x: x["view_count"], reverse=True)

        # Limit to max_results
        return filtered[:max_results]

    except subprocess.TimeoutExpired:
        print("yt-dlp search timed out", file=sys.stderr)
        return []
    except FileNotFoundError:
        print("yt-dlp not found. Install: brew install yt-dlp", file=sys.stderr)
        return []


def _format_duration(seconds) -> str:
    """Format seconds to HH:MM:SS or MM:SS"""
    seconds = int(seconds)
    h, remainder = divmod(seconds, 3600)
    m, s = divmod(remainder, 60)
    if h > 0:
        return f"{h}:{m:02d}:{s:02d}"
    return f"{m}:{s:02d}"


def _format_date(date_str: str) -> str:
    """Format YYYYMMDD to YYYY-MM-DD"""
    if len(date_str) == 8:
        return f"{date_str[:4]}-{date_str[4:6]}-{date_str[6:]}"
    return date_str


def display_results(videos: list) -> str:
    """Format search results for display"""
    if not videos:
        return "No videos found matching criteria."

    lines = []
    for i, v in enumerate(videos, 1):
        views_k = v["view_count"] / 1000
        if views_k >= 1000:
            views_str = f"{views_k/1000:.1f}M"
        else:
            views_str = f"{views_k:.0f}k"

        lines.append(
            f"{i}. \"{v['title']}\" — {views_str} views, {v['duration_formatted']} ({v['channel']})"
        )
        lines.append(f"   {v['url']}")

    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description="Search YouTube for learning videos")
    parser.add_argument("--topic", required=True, help="Search topic")
    parser.add_argument("--max-results", type=int, default=10, help="Max results (default: 10)")
    parser.add_argument("--min-views", type=int, default=1000, help="Min view count (default: 1000)")
    parser.add_argument("--min-duration", type=int, default=300, help="Min duration in seconds (default: 300)")
    parser.add_argument("--json", action="store_true", help="Output as JSON")

    args = parser.parse_args()

    print(f"Searching YouTube for: {args.topic}...", file=sys.stderr)
    videos = search_youtube(
        topic=args.topic,
        max_results=args.max_results,
        min_views=args.min_views,
        min_duration=args.min_duration,
    )

    if args.json:
        print(json.dumps(videos, indent=2, ensure_ascii=False))
    else:
        print(display_results(videos))


if __name__ == "__main__":
    main()
