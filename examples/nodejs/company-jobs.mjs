// Get a company's jobs with the ScrapeBadger LinkedIn Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/company-jobs.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/company-jobs

const companyId = '1035';

const response = await fetch(`https://scrapebadger.com/v1/linkedin/companies/${encodeURIComponent(companyId)}/jobs`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
