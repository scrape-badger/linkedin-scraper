// Get a job posting with the ScrapeBadger LinkedIn Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/job.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-job

const jobId = '4495272275';

const response = await fetch(`https://scrapebadger.com/v1/linkedin/jobs/${encodeURIComponent(jobId)}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
