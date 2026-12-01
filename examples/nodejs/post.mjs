// Get a post with the ScrapeBadger LinkedIn Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/post.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/linkedin/get-post

const postSlug = 'google_meet-gemini-4-neon-bringing-frontier-level-activity-7528938346799161344-MtsX';

const response = await fetch(`https://scrapebadger.com/v1/linkedin/posts/${encodeURIComponent(postSlug)}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
