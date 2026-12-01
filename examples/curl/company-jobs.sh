#!/usr/bin/env bash
# Get a company's jobs with the ScrapeBadger LinkedIn Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/company-jobs.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/company-jobs

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/linkedin/companies/1035/jobs" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
