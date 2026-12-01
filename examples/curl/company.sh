#!/usr/bin/env bash
# Get a company page with the ScrapeBadger LinkedIn Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/company.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-company

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/linkedin/companies/microsoft" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
