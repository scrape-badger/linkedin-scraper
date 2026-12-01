#!/usr/bin/env bash
# Get a post with the ScrapeBadger LinkedIn Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/post.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-post

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/linkedin/posts/google_meet-gemini-4-neon-bringing-frontier-level-activity-7528938346799161344-MtsX" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
