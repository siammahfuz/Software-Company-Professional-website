/**
 * Generates lightweight, project-specific interface preview SVGs used in the
 * portfolio gallery. Run with: node scripts/generate-gallery.js
 */
const fs = require('fs');
const path = require('path');

const outDir = path.join(__dirname, '..', 'public', 'assets', 'images', 'projects', 'gallery');
fs.mkdirSync(outDir, { recursive: true });

const projects = [
  { slug: 'ecommerce-website', title: 'E-Commerce Website', accent: '#1685FF', type: 'commerce' },
  { slug: 'garments-products-selling-website', title: 'Garments Storefront', accent: '#EC4899', type: 'commerce' },
  { slug: 'online-course-selling-website', title: 'Online Course Platform', accent: '#8B5CF6', type: 'learning' },
  { slug: 'crm-customer-relationship-management', title: 'CRM Pipeline', accent: '#0756D8', type: 'dashboard' },
  { slug: 'hrm-human-resource-management', title: 'HRM Dashboard', accent: '#0EA5A4', type: 'dashboard' },
  { slug: 'invoice-management-system', title: 'Invoice Management', accent: '#F59E0B', type: 'finance' },
  { slug: 'school-management-system', title: 'School Management', accent: '#22C55E', type: 'learning' },
];

const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');

function header(title, accent, variant) {
  return `
  <rect width="1200" height="800" fill="#071B3A"/>
  <rect x="0" y="0" width="1200" height="800" fill="url(#bg)"/>
  <g opacity=".12" stroke="#9CC8FF">
    <path d="M0 160H1200M0 320H1200M0 480H1200M0 640H1200"/>
    <path d="M200 0V800M400 0V800M600 0V800M800 0V800M1000 0V800"/>
  </g>
  <circle cx="1050" cy="110" r="250" fill="${accent}" opacity=".18"/>
  <text x="72" y="86" font-family="Inter, Segoe UI, sans-serif" font-size="17" font-weight="700" letter-spacing="4" fill="#7DB7F5">CASE STUDY · ${String(variant).padStart(2, '0')}</text>
  <text x="72" y="136" font-family="Sora, Segoe UI, sans-serif" font-size="40" font-weight="700" fill="#FFFFFF">${esc(title)}</text>
  <rect x="72" y="170" width="1056" height="560" rx="20" fill="#0B2547" stroke="#20446F"/>
  <rect x="72" y="170" width="1056" height="48" rx="20" fill="#0E2C54"/>
  <rect x="72" y="198" width="1056" height="20" fill="#0E2C54"/>
  <circle cx="104" cy="194" r="6" fill="#FF6B6B"/>
  <circle cx="124" cy="194" r="6" fill="#FBBF24"/>
  <circle cx="144" cy="194" r="6" fill="#34D399"/>
  <rect x="176" y="186" width="410" height="16" rx="8" fill="#153A66"/>
  <rect x="960" y="184" width="126" height="20" rx="10" fill="${accent}" opacity=".8"/>`;
}

function commerce(accent) {
  return `
  <rect x="96" y="244" width="190" height="462" rx="14" fill="#0A2244"/>
  <rect x="116" y="270" width="86" height="12" rx="6" fill="${accent}"/>
  ${[0, 1, 2, 3, 4].map((i) => `<rect x="116" y="${310 + i * 46}" width="${150 - (i % 2) * 30}" height="12" rx="6" fill="#2A5583"/>`).join('')}
  ${[0, 1, 2, 3].map((i) => `
    <rect x="${312 + (i % 2) * 394}" y="${252 + Math.floor(i / 2) * 218}" width="374" height="196" rx="14" fill="#0E2C54"/>
    <rect x="${328 + (i % 2) * 394}" y="${266 + Math.floor(i / 2) * 218}" width="342" height="104" rx="10" fill="url(#tile)"/>
    <rect x="${328 + (i % 2) * 394}" y="${386 + Math.floor(i / 2) * 218}" width="170" height="12" rx="6" fill="#DDEBFF"/>
    <rect x="${328 + (i % 2) * 394}" y="${410 + Math.floor(i / 2) * 218}" width="96" height="10" rx="5" fill="#5279A6"/>
    <rect x="${592 + (i % 2) * 394}" y="${402 + Math.floor(i / 2) * 218}" width="78" height="28" rx="14" fill="${accent}"/>`).join('')}`;
}

function dashboard(accent) {
  return `
  <rect x="96" y="244" width="190" height="462" rx="14" fill="#0A2244"/>
  <rect x="116" y="270" width="96" height="12" rx="6" fill="${accent}"/>
  ${[0, 1, 2, 3, 4, 5].map((i) => `<rect x="116" y="${306 + i * 42}" width="${142 - (i % 3) * 22}" height="10" rx="5" fill="#2A5583"/>`).join('')}
  ${[0, 1, 2].map((i) => `
    <rect x="${312 + i * 266}" y="252" width="250" height="108" rx="14" fill="#0E2C54"/>
    <rect x="${330 + i * 266}" y="272" width="70" height="10" rx="5" fill="#5279A6"/>
    <rect x="${330 + i * 266}" y="298" width="${92 + i * 18}" height="24" rx="6" fill="${i === 0 ? accent : '#DDEBFF'}"/>
    <rect x="${330 + i * 266}" y="334" width="54" height="8" rx="4" fill="#2A5583"/>`).join('')}
  <rect x="312" y="378" width="790" height="180" rx="14" fill="#0E2C54"/>
  <rect x="332" y="400" width="130" height="12" rx="6" fill="#DDEBFF"/>
  ${[38, 74, 56, 104, 82, 128, 98, 142].map((h, i) => `<rect x="${348 + i * 92}" y="${530 - h}" width="42" height="${h}" rx="8" fill="${i === 7 ? accent : '#1E4C7E'}"/>`).join('')}
  <rect x="312" y="576" width="790" height="130" rx="14" fill="#0E2C54"/>
  ${[0, 1, 2].map((i) => `<rect x="332" y="${600 + i * 32}" width="${700 - i * 120}" height="12" rx="6" fill="#2A5583"/>`).join('')}
  <rect x="960" y="596" width="120" height="28" rx="14" fill="${accent}"/>`;
}

function finance(accent) {
  return `
  <rect x="96" y="244" width="230" height="462" rx="14" fill="#0A2244"/>
  <rect x="118" y="272" width="104" height="12" rx="6" fill="${accent}"/>
  ${[0, 1, 2, 3, 4].map((i) => `<rect x="118" y="${312 + i * 44}" width="${170 - (i % 2) * 34}" height="10" rx="5" fill="#2A5583"/>`).join('')}
  <rect x="352" y="252" width="750" height="170" rx="14" fill="#0E2C54"/>
  <rect x="376" y="276" width="180" height="14" rx="7" fill="#DDEBFF"/>
  ${[0, 1, 2, 3].map((i) => `<rect x="376" y="${312 + i * 26}" width="${640 - i * 80}" height="9" rx="4" fill="#2A5583"/>`).join('')}
  <rect x="352" y="442" width="470" height="264" rx="14" fill="#0E2C54"/>
  <rect x="374" y="466" width="130" height="12" rx="6" fill="#DDEBFF"/>
  ${[0, 1, 2, 3].map((i) => `<rect x="374" y="${500 + i * 46}" width="${380 - i * 40}" height="10" rx="5" fill="#2A5583"/>`).join('')}
  <rect x="838" y="442" width="264" height="264" rx="14" fill="#0E2C54"/>
  <circle cx="970" cy="556" r="58" fill="none" stroke="#1E4C7E" stroke-width="22"/>
  <path d="M970 498a58 58 0 0 1 50 87" fill="none" stroke="${accent}" stroke-width="22" stroke-linecap="round"/>
  <rect x="930" y="642" width="80" height="10" rx="5" fill="#5279A6"/>`;
}

function learning(accent) {
  return `
  <rect x="96" y="244" width="190" height="462" rx="14" fill="#0A2244"/>
  <rect x="116" y="270" width="92" height="12" rx="6" fill="${accent}"/>
  ${[0, 1, 2, 3, 4].map((i) => `<rect x="116" y="${310 + i * 46}" width="${140 - (i % 2) * 26}" height="10" rx="5" fill="#2A5583"/>`).join('')}
  <rect x="312" y="252" width="790" height="250" rx="14" fill="#0E2C54"/>
  <rect x="336" y="276" width="470" height="152" rx="12" fill="url(#tile)"/>
  <circle cx="571" cy="352" r="28" fill="${accent}"/>
  <path d="M563 338l22 14-22 14z" fill="#fff"/>
  <rect x="830" y="286" width="240" height="14" rx="7" fill="#DDEBFF"/>
  ${[0, 1, 2, 3].map((i) => `<rect x="830" y="${320 + i * 26}" width="${210 - i * 28}" height="9" rx="4" fill="#2A5583"/>`).join('')}
  <rect x="830" y="438" width="160" height="34" rx="17" fill="${accent}"/>
  ${[0, 1, 2].map((i) => `
    <rect x="${312 + i * 266}" y="522" width="250" height="184" rx="14" fill="#0E2C54"/>
    <rect x="${330 + i * 266}" y="542" width="214" height="82" rx="10" fill="#153A66"/>
    <rect x="${330 + i * 266}" y="638" width="150" height="10" rx="5" fill="#DDEBFF"/>
    <rect x="${330 + i * 266}" y="660" width="90" height="8" rx="4" fill="#5279A6"/>`).join('')}`;
}

const renderers = { commerce, dashboard, finance, learning };

for (const project of projects) {
  for (const variant of [1, 2]) {
    const body = renderers[project.type](variant === 1 ? project.accent : '#5AA9FF');
    const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="800" viewBox="0 0 1200 800" fill="none" role="img" aria-label="${esc(project.title)} interface preview ${variant}">
  <defs>
    <linearGradient id="bg" x1="0" y1="0" x2="1200" y2="800" gradientUnits="userSpaceOnUse">
      <stop stop-color="#071B3A"/><stop offset="1" stop-color="#0A2B5E"/>
    </linearGradient>
    <linearGradient id="tile" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="${project.accent}" stop-opacity=".85"/><stop offset="1" stop-color="#0A2244"/>
    </linearGradient>
  </defs>
  ${header(project.title, project.accent, variant)}
  ${body}
</svg>`;
    fs.writeFileSync(path.join(outDir, `${project.slug}-${variant}.svg`), svg, 'utf8');
  }
}

console.log(`Generated ${projects.length * 2} gallery previews in ${outDir}`);
