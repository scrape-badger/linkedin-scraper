#!/usr/bin/env bash
# Get a public profile with the ScrapeBadger LinkedIn Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/profile.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-profile

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/linkedin/profiles/satyanadella" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
