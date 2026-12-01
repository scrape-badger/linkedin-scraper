// Look up a company or location ID with the ScrapeBadger LinkedIn Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/geo-suggest.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/geo-suggest

const params = new URLSearchParams({
  query: 'Microsoft',
  type: 'company',
});

const response = await fetch(`https://scrapebadger.com/v1/linkedin/geo/suggest?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
