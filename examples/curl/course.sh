#!/usr/bin/env bash
# Get a LinkedIn Learning course with the ScrapeBadger LinkedIn Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/course.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-course

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/linkedin/learning/satya-nadella-and-rishi-sunak-on-what-comes-next-for-ai" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
