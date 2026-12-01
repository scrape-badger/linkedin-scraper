// Get a school page with the ScrapeBadger LinkedIn Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/school.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-school

const universalName = 'stanford-university';

const response = await fetch(`https://scrapebadger.com/v1/linkedin/schools/${encodeURIComponent(universalName)}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
