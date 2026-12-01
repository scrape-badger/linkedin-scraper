#!/usr/bin/env bash
# Look up a company or location ID with the ScrapeBadger LinkedIn Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/geo-suggest.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/geo-suggest

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/linkedin/geo/suggest" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=Microsoft' \
  --data-urlencode 'type=company'
