"""Get a company page with the ScrapeBadger LinkedIn Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/company.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-company
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

universal_name = "microsoft"

response = requests.get(
    f"https://scrapebadger.com/v1/linkedin/companies/{universal_name}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
