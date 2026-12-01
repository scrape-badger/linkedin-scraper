"""Get a post with the ScrapeBadger LinkedIn Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/post.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-post
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

post_slug = "google_meet-gemini-4-neon-bringing-frontier-level-activity-7528938346799161344-MtsX"

response = requests.get(
    f"https://scrapebadger.com/v1/linkedin/posts/{post_slug}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
