"""Get a public profile with the ScrapeBadger LinkedIn Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/profile.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-profile
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

public_id = "satyanadella"

response = requests.get(
    f"https://scrapebadger.com/v1/linkedin/profiles/{public_id}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
