#!/usr/bin/env bash
# Search jobs with the ScrapeBadger LinkedIn Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/jobs-search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/search-jobs

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/linkedin/jobs/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'keywords=data engineer' \
  --data-urlencode 'location=New York' \
  --data-urlencode 'date_posted=past_week'
