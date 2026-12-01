"""Get a LinkedIn Learning course with the ScrapeBadger LinkedIn Scraper API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/course.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-course
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

course_slug = "satya-nadella-and-rishi-sunak-on-what-comes-next-for-ai"

response = requests.get(
    f"https://scrapebadger.com/v1/linkedin/learning/{course_slug}",
    headers={"X-API-Key": API_KEY},
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
