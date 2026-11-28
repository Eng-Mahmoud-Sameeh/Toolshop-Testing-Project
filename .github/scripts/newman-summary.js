// Turns Newman's JSON report into a short Markdown table for the GitHub run page.
// Usage: node .github/scripts/newman-summary.js reports/api-results.json
const fs = require('fs');

const file = process.argv[2];
if (!fs.existsSync(file)) {
  console.log('### API tests\nNo results file was produced (Newman did not run).');
  process.exit(0);
}

const run = JSON.parse(fs.readFileSync(file, 'utf8')).run;
const s = run.stats;
const row = (name, stat) => `| ${name} | ${stat.total} | ${stat.failed} |`;

const lines = [
  '### API tests (Newman)',
  '',
  '| | Executed | Failed |',
  '|---|---|---|',
  row('Requests', s.requests),
  row('Assertions', s.assertions),
  '',
];

if (run.failures.length > 0) {
  lines.push('**Failures**', '');
  run.failures.forEach((f, i) => {
    lines.push(`${i + 1}. \`${f.source.name}\`: ${f.error.test || f.error.name} (${f.error.message})`);
  });
} else {
  lines.push('All assertions passed.');
}

console.log(lines.join('\n'));
