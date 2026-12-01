#!/usr/bin/env bash
# Get a job posting with the ScrapeBadger LinkedIn Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/job.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-job

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/linkedin/jobs/4495272275" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
