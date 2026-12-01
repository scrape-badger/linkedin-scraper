"""Search jobs with the ScrapeBadger LinkedIn Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/jobs-search.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/search-jobs
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/linkedin/jobs/search",
    headers={"X-API-Key": API_KEY},
    params={
        "keywords": "data engineer",
        "location": "New York",
        "date_posted": "past_week",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
