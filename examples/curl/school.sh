#!/usr/bin/env bash
# Get a school page with the ScrapeBadger LinkedIn Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/school.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-school

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/linkedin/schools/stanford-university" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
