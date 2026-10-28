const fs = require('fs');
const path = require('path');

const root = __dirname;
const green = '#00E676';
const greenText = '#00AF5C';
const ink = '#101412';
const muted = '#5F6E65';
const line = '#D8E6DE';
const dark = '#0D1812';

function esc(value) {
  return String(value).replace(/[&<>"']/g, char => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&apos;'}[char]));
}

function lines(items, x, y, size = 24, color = ink, weight = 500, gap = 34, anchor = 'start') {
  return items.map((item, index) => `<text x="${x}" y="${y + index * gap}" text-anchor="${anchor}" fill="${color}" font-family="Inter, sans-serif" font-size="${size}" font-weight="${weight}">${esc(item)}</text>`).join('\n');
}

function start(title, description) {
  return `<svg xmlns="http://www.w3.org/2000/svg" width="1600" height="900" viewBox="0 0 1600 900" role="img" aria-labelledby="title desc">
  <title id="title">${esc(title)}</title>
  <desc id="desc">${esc(description)}</desc>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&amp;family=JetBrains+Mono:wght@500;600&amp;display=block');
    text { font-family: Inter, sans-serif !important; }
    .mono { font-family: "JetBrains Mono", monospace !important; }
  </style>
  <defs>
    <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#FBFDFC"/><stop offset="0.62" stop-color="#F3FBF7"/><stop offset="1" stop-color="#E9FFF3"/></linearGradient>
    <filter id="shadow" x="-20%" y="-30%" width="140%" height="170%"><feDropShadow dx="0" dy="12" stdDeviation="16" flood-color="#143825" flood-opacity="0.10"/></filter>
  </defs>`;
}

function background() {
  return `<g id="01_background"><rect width="1600" height="900" fill="url(#bg)"/><circle cx="1435" cy="55" r="330" fill="${green}" opacity="0.055"/><path d="M70 705 H1530" stroke="#C6D8CE" stroke-width="1" stroke-dasharray="3 12" opacity="0.38"/></g>`;
}

function heading(label, title, subtitle) {
  return `<g id="02_heading"><text class="mono" x="92" y="92" fill="${greenText}" font-size="20" font-weight="700" letter-spacing="3">${esc(label.toUpperCase())}</text><text x="92" y="170" fill="${ink}" font-size="62" font-weight="800">${esc(title)}</text><text x="94" y="225" fill="#44534B" font-size="27">${esc(subtitle)}</text><rect x="92" y="258" width="250" height="11" rx="6" fill="${green}"/></g>`;
}

function footer(tag) {
  return `<g id="05_brand"><text x="92" y="853" fill="${ink}" font-size="31" font-weight="800">Findrix</text><path d="M202 840 L216 854 L240 820" fill="none" stroke="${green}" stroke-width="9" stroke-linecap="round" stroke-linejoin="round"/><text class="mono" x="1508" y="850" text-anchor="end" fill="#637269" font-size="16">${esc(tag.toUpperCase())}</text></g></svg>`;
}

function comparison(data) {
  const count = data.cards.length;
  const gap = 26;
  const totalWidth = 1416;
  const width = (totalWidth - gap * (count - 1)) / count;
  const cards = data.cards.map((card, index) => {
    const x = 92 + index * (width + gap);
    const fill = card.dark ? dark : '#FFFFFF';
    const textColor = card.dark ? '#FFFFFF' : ink;
    const mutedColor = card.dark ? '#B7C8BE' : muted;
    const metricSize = card.metric && card.metric.length > 14 ? 34 : card.metric && card.metric.length > 11 ? 40 : 48;
    return `<g id="card_${index + 1}"><rect x="${x}" y="340" width="${width}" height="330" rx="30" fill="${fill}" stroke="${card.dark ? dark : line}" filter="url(#shadow)"/><circle cx="${x + 44}" cy="386" r="20" fill="${green}"/><text x="${x + 44}" y="393" text-anchor="middle" fill="${dark}" font-size="17" font-weight="800">${index + 1}</text>${lines(card.title, x + 82, 395, 28, textColor, 750, 33)}${lines(card.body, x + 36, 500, 21, mutedColor, 500, 37)}${card.metric ? `<text x="${x + 36}" y="626" fill="${card.dark ? green : greenText}" font-size="${metricSize}" font-weight="800">${esc(card.metric)}</text>` : ''}</g>`;
  }).join('\n');
  return `${start(data.title, data.description)}${background()}${heading(data.label, data.title, data.subtitle)}<g id="03_primary_visual">${cards}</g><g id="04_rule"><rect x="92" y="708" width="1416" height="92" rx="24" fill="#E4FBEE" stroke="#AEEAC9"/><text class="mono" x="128" y="744" fill="${greenText}" font-size="17" font-weight="700" letter-spacing="2">${esc(data.ruleLabel.toUpperCase())}</text><text x="128" y="780" fill="${ink}" font-size="26" font-weight="750">${esc(data.rule)}</text></g>${footer(data.tag)}`;
}

function flow(data) {
  const count = data.steps.length;
  const gap = 22;
  const totalWidth = 1416;
  const width = (totalWidth - gap * (count - 1)) / count;
  const cards = data.steps.map((step, index) => {
    const x = 92 + index * (width + gap);
    const darkCard = index === data.focus;
    const connector = index < count - 1 ? `<path d="M${x + width + 5} 497 H${x + width + gap - 5}" stroke="#81978B" stroke-width="4"/><path d="M${x + width + gap - 17} 486 L${x + width + gap - 5} 497 L${x + width + gap - 17} 508" fill="none" stroke="#81978B" stroke-width="4" stroke-linecap="round"/>` : '';
    return `<g id="step_${index + 1}"><rect x="${x}" y="350" width="${width}" height="290" rx="28" fill="${darkCard ? dark : '#FFFFFF'}" stroke="${darkCard ? dark : line}" filter="url(#shadow)"/><circle cx="${x + 40}" cy="392" r="18" fill="${green}"/><text x="${x + 40}" y="399" text-anchor="middle" fill="${dark}" font-size="16" font-weight="800">${index + 1}</text>${lines(step.title, x + 30, 460, 25, darkCard ? '#FFFFFF' : ink, 750, 31)}${lines(step.body, x + 30, 554, 18, darkCard ? '#B9C9C0' : muted, 500, 28)}${connector}</g>`;
  }).join('\n');
  return `${start(data.title, data.description)}${background()}${heading(data.label, data.title, data.subtitle)}<g id="03_primary_visual">${cards}</g><g id="04_rule"><rect x="92" y="696" width="1416" height="104" rx="24" fill="#E4FBEE" stroke="#AEEAC9"/><text class="mono" x="128" y="735" fill="${greenText}" font-size="17" font-weight="700" letter-spacing="2">${esc(data.ruleLabel.toUpperCase())}</text><text x="128" y="775" fill="${ink}" font-size="27" font-weight="750">${esc(data.rule)}</text></g>${footer(data.tag)}`;
}

function router(data) {
  const rowHeight = 74;
  const startY = 350;
  const rows = data.rows.map((row, index) => {
    const y = startY + index * 86;
    const warning = row.warning;
    return `<g id="route_${index + 1}"><rect x="92" y="${y}" width="600" height="${rowHeight}" rx="19" fill="${warning ? '#FFF8F2' : '#FFFFFF'}" stroke="${warning ? '#EBD5C4' : line}" filter="url(#shadow)"/><circle cx="132" cy="${y + 37}" r="13" fill="${warning ? '#F2A15C' : green}"/><text x="165" y="${y + 45}" fill="${ink}" font-size="23" font-weight="700">${esc(row.from)}</text><path d="M714 ${y + 37} H952" stroke="${warning ? '#A99586' : '#88A095'}" stroke-width="3" stroke-dasharray="7 9"/><path d="M938 ${y + 24} L952 ${y + 37} L938 ${y + 50}" fill="none" stroke="${warning ? '#A99586' : '#88A095'}" stroke-width="3"/><rect x="976" y="${y}" width="532" height="${rowHeight}" rx="19" fill="${index === 0 ? dark : warning ? '#FFF8F2' : '#FFFFFF'}" stroke="${index === 0 ? dark : warning ? '#EBD5C4' : '#B8EBCF'}"/><text x="1014" y="${y + 45}" fill="${index === 0 ? '#FFFFFF' : ink}" font-size="23" font-weight="700">${esc(row.to)}</text></g>`;
  }).join('\n');
  return `${start(data.title, data.description)}${background()}${heading(data.label, data.title, data.subtitle)}<g id="03_column_labels"><text class="mono" x="110" y="320" fill="#68766E" font-size="17" font-weight="700" letter-spacing="2">${esc(data.leftLabel.toUpperCase())}</text><text class="mono" x="1060" y="320" fill="#68766E" font-size="17" font-weight="700" letter-spacing="2">${esc(data.rightLabel.toUpperCase())}</text></g><g id="04_routes">${rows}</g>${footer(data.tag)}`;
}

const sets = [
  {
    slug: 'ai-share-of-voice-defensible-methodology',
    source: 'SMM/articles/research/ai-share-of-voice-defensible-methodology/article-draft.md',
    banners: [
      ['01-same-answers-different-denominator.svg', comparison({label:'Metric design',title:'The denominator changes the answer',subtitle:'The same 100 AI answers can produce two correct percentages.',description:'Same answers produce 30 percent response visibility and 50 percent tracked-brand mention share.',cards:[{title:['Response visibility'],body:['Brand A appears in 30','of 100 tracked answers'],metric:'30%'},{title:['Tracked-brand','mention share'],body:['Brand A has 30 of 60','tracked-brand mentions'],metric:'50%',dark:true}],ruleLabel:'What changed',rule:'The answers stayed fixed. Only the denominator — and therefore the claim — changed.',tag:'AI Share of Voice · Denominators'})],
      ['02-three-methods-three-claims.svg', comparison({label:'Method selection',title:'Three methods answer three questions',subtitle:'Choose the calculation only after defining the decision.',description:'Three AI Share of Voice methods support different claims.',cards:[{title:['Response','visibility'],body:['Share of tracked answers','where the brand appears'],metric:'INCLUSION'},{title:['Mention','share'],body:['Share of mentions inside','a fixed competitor set'],metric:'PROMINENCE',dark:true},{title:['Weighted','exposure'],body:['Modeled visibility after','applying demand weights'],metric:'DIRECTION'}],ruleLabel:'Boundary',rule:'None of these methods measures AI market share, audience reach or revenue by itself.',tag:'AI Share of Voice · Methods'})],
      ['03-audit-the-measurement-design.svg', flow({label:'Measurement audit',title:'Audit the design behind the percentage',subtitle:'A correct formula can still fail when its sample changes.',description:'Five fields that make AI Share of Voice inspectable.',steps:[{title:['Prompts'],body:['Fixed set','Known origin']},{title:['Competitors'],body:['Explicit list','Stable scope']},{title:['Engines'],body:['Separate results','No hidden blend']},{title:['Repeats'],body:['Enough runs','Show ranges']},{title:['Method'],body:['Versioned formula','Visible weights']}],focus:2,ruleLabel:'Defensibility test',rule:'If the prompt set, competitor set or method changed, do not present the movement as one trend.',tag:'AI Share of Voice · Audit'})]
    ]
  },
  {
    slug: 'fix-incorrect-ai-brand-information',
    source: 'SMM/articles/04_article_fix-incorrect-ai-brand-information.md',
    banners: [
      ['01-verify-the-claim.svg', flow({label:'Step 1',title:'Verify the error before fixing it',subtitle:'One screenshot is an alert, not yet a diagnosis.',description:'A repeatable test separates factual mismatch, opinion and generation variation.',steps:[{title:['Freeze the','question'],body:['Exact wording','Same settings']},{title:['Save the','answer'],body:['Engine · date','Visible sources']},{title:['Repeat the','same test'],body:['Do not rewrite','the prompt']},{title:['Classify the','result'],body:['Fact · opinion','or variation']}],focus:2,ruleLabel:'Output',rule:'The answer states X; the current authoritative source states Y.',tag:'Incorrect AI Information · Verify'})],
      ['02-fix-the-evidence-surface.svg', router({label:'Step 3',title:'Fix the surface carrying the wrong fact',subtitle:'The correct action depends on where the old information lives.',description:'Decision router for correcting owned, third-party, stale-index and mixed-source errors.',leftLabel:'Wrong fact lives on',rightLabel:'First action',rows:[{from:'Your own page',to:'Correct the canonical page'},{from:'A third-party page',to:'Request a source update'},{from:'A stale index or blocked crawl',to:'Restore access and request recrawl'},{from:'Unknown or mixed sources',to:'Remove conflicts and keep tracing',warning:true}],tag:'Incorrect AI Information · Source'})],
      ['03-recheck-the-same-test.svg', flow({label:'Validation',title:'Recheck the same test after the fix',subtitle:'A changed prompt cannot prove that the correction worked.',description:'Before and after validation sequence for an AI brand-information correction.',steps:[{title:['Baseline'],body:['Saved answer','Fixed question']},{title:['Correct'],body:['Change the','source fact']},{title:['Discover'],body:['Recrawl','and access']},{title:['Rerun'],body:['Same engines','Same question']},{title:['Decide'],body:['Changed?','Inspect or stop']}],focus:3,ruleLabel:'Success criterion',rule:'Confirm the factual claim across repeated runs — not one improved screenshot.',tag:'Incorrect AI Information · Remeasure'})]
    ]
  },
  {
    slug: 'how-ai-search-engines-retrieve-and-cite-sources',
    source: 'SMM/articles/drafts/how-ai-search-engines-retrieve-and-cite-sources.md',
    banners: [
      ['01-four-gates-in-the-source-path.svg', flow({label:'Source path',title:'A page must pass four gates',subtitle:'Diagnose the earliest failed stage before changing content.',description:'Four stages between a published page and supported claim in an AI answer.',steps:[{title:['Access and','eligibility'],body:['Can search','reach it?']},{title:['Retrieval'],body:['Does it answer','the question?']},{title:['Selection'],body:['Was this source','chosen?']},{title:['Claim','support'],body:['Does the passage','support the claim?']}],focus:0,ruleLabel:'Diagnostic rule',rule:'A later-stage improvement cannot repair an earlier-stage failure.',tag:'AI Citations · Source Path'})],
      ['02-match-claim-to-source.svg', comparison({label:'Evidence roles',title:'Match the claim to the right source',subtitle:'One page should not be asked to prove every kind of claim.',description:'Current facts, technical mechanisms and comparative judgments require different evidence surfaces.',cards:[{title:['Current product','fact'],body:['Price · feature','integration · availability'],metric:'PRODUCT DOCS'},{title:['Method or','mechanism'],body:['Traceable expertise','and primary evidence'],metric:'PRIMARY SOURCE',dark:true},{title:['Comparison or','recommendation'],body:['A brand cannot validate','its own superiority'],metric:'INDEPENDENT'}],ruleLabel:'Evidence fit',rule:'Choose the source qualified to carry the claim — not the source easiest to publish.',tag:'AI Citations · Evidence Roles'})],
      ['03-presence-versus-support.svg', comparison({label:'Citation audit',title:'Source presence is not source support',subtitle:'A visible URL does not prove the nearby statement.',description:'Citation presence and claim support are separate observations.',cards:[{title:['Source','presence'],body:['Was a URL cited?','Which page appeared?'],metric:'VISIBLE'},{title:['Claim','support'],body:['Does the cited passage','support the statement?'],metric:'VERIFIED',dark:true}],ruleLabel:'Retest',rule:'Track both fields across the same questions and engines after every change.',tag:'AI Citations · Presence vs Support'})]
    ]
  }
];

for (const set of sets) {
  const folder = path.join(root, set.slug);
  const svgDir = path.join(folder, 'svg');
  const previewDir = path.join(folder, 'preview');
  fs.mkdirSync(svgDir, {recursive: true});
  fs.mkdirSync(previewDir, {recursive: true});
  const brief = [`# Banner set: ${set.slug}`, '', `- Source: \`${set.source}\``, '- Scope: three banners', '- Format: editable layered SVG plus PNG preview', '- Fonts: Inter and JetBrains Mono', '', '## Files', ''];
  for (const [filename, content] of set.banners) {
    fs.writeFileSync(path.join(svgDir, filename), content, 'utf8');
    brief.push(`- \`svg/${filename}\``);
    brief.push(`- \`preview/${filename.replace('.svg', '.png')}\``);
  }
  fs.writeFileSync(path.join(folder, 'banner-brief.md'), brief.join('\n') + '\n', 'utf8');
}

console.log(`Generated ${sets.reduce((sum, set) => sum + set.banners.length, 0)} SVG banners.`);
