# Version history

Oldest first. Moved out of README.md on 2026-11-11; README now holds only the project table and a maintenance pointer.

## Shell v8 (2026-10-30)

Static. No build step. Serve the folder root (GitHub Pages / Vercel / `python3 -m http.server`).

## Files
- `index.html` — shell: header, hero, project list, about, contact, detail root.
- `assets/site.css` — tokens and layout. Colors at the top of the file.
- `assets/site.js` — home list (`PROJECTS`), external links (`LINKS`), contribution text, detail renderer, hash router, typing.
- `assets/details.js` — project copy, carried over from r7 unchanged except: Multi-Factor sample metrics removed.
- `assets/spy-figure.js` — the real SPY/IEF chart (472 KB, loads deferred).
- `malaria_dashboard_v3_8_4.html`, `projects/spy-ief/` — unchanged from r7.

## Before publishing — fill or confirm
1. `[RENDER_URL]` in `assets/site.js` → done 2026-11-01: `LINKS['bankroll-risk'].app` holds `https://poker-analytics-suite.onrender.com/`.
2. GitHub profile URL (`github.com/Suzanneisgenius`) — confirm.
3. Project years in `PROJECTS` (2026 / 2024–26 / 2026 / 2025) — confirm.
4. Hero third line (the typed one) — edit wording in `index.html`, id `hero-typed`.
5. About: Guangzhou Futures sentence — confirm wording.
6. CV: add `cv/Xinrui_Song_CV.pdf` (public version, no phone/address) and a link in `.hero-links` and the terminal.
7. Poker screenshot: once available, add to `DETAILS['bankroll-risk'].screenshot`.

## Removed from r7 on purpose
Particles, scroll-reveal, stat tiles, evidence matrix, certificate wall, stack cards, decorative motifs (cards / candlesticks / map), BI and Weather projects (now one sentence in About), preview banner, placeholders.

## v8: the spec-sheet system (site-wide)
One ruled component, `.spec` / `.spec-row` / `.spec-item`, carries every block of facts:
- Project page: title → exhibit (real figure if any) → spec sheet (Project / Tools / Open, then key numbers; notes as footnotes) → research question (t2) → My part (body size) → summary → six sections.
- Home rows: title → one-line summary → compact spec row (Project / Tools / Access).
- About: spec sheet (Degree / Graduation / Minors / Certificate / Applying to) → two paragraphs → email line.
Accent colour now appears only on link hover and the terminal caret. No coloured borders, no tiles, no cards.

## v5 changes
- Hero now follows reference 03: portrait → name → two lines → one row of links. About / Education / Contact open a terminal under the links and type their content (4 ms/char, cancel on switch, links disabled while typing, deep links `#t/about`, `#t/education`, `#t/contact`). Projects scrolls down; GitHub / LinkedIn carry ↗.
- Random-walk canvas removed. Contact section removed (contact lives in the terminal; About keeps one email line).
- Portrait: drop `images/portrait.jpg` (square, ≥ 512 px) and it appears automatically, in colour. Without the file the hero simply has no image.
- Terminal content is in three `<template>` blocks in `index.html`; edit text there.

## v4 changes
- Type: IBM Plex Sans 300/400/500. Three sizes (`.t1` 56, `.t2` 28, body 17) plus mono meta 13. Hierarchy by size and grey, not weight (from reference 01).
- Header: brand pill / centred pill nav / dark "Email me" pill with theme toggle (from reference 02). Pill hidden under 760px.
- Ghost nav: fixed right-edge section list, light grey, current section in ink; desktop ≥1100px only (from reference 01).
- Project list: numbered rows 01–04 with year under the number.
- Project page: two-column header (metadata column: Type / Year / My role / Tools / Open; text column: question, summary, My part), fixed side arrows with neighbour numbers on desktop, bottom pager everywhere (from reference 01).
- Hero: live random-walk simulation on canvas (360 walks, absorbing barrier), labelled as a simulation. rAF, ~2.2 s ease-out, static under reduced motion, paused when the tab is hidden, repainted on resize and theme change (motion discipline from reference 02).
- Motion inventory, complete: hero canvas draw, two typing spots, hover colour on titles/links, pill hover background. Nothing else moves.

## Typing effect
Two places: hero third line (on load) and the contact terminal (when it scrolls into view). Content lives in HTML; the script types the plain text then restores the HTML. Plays once per session (`sessionStorage`), skipped under `prefers-reduced-motion`.

## v8.1 (2026-10-31) — pre-publish fixes
- `details.js`: removed the r7 `eyebrow`, `prev`, `next` fields (the renderer never read them; `prev`/`next` pointed at removed projects) and the SPY `actions` flag, so the SPY spec sheet now shows its three key numbers. Poker footnotes and the Malaria coverage label no longer use middle-dot strings. Numbers and caveats unchanged.
- Favicon (`images/favicon-32.png`, `images/apple-touch-icon.png`) and a text-only OG image (`images/og.png`, 1200×630), both drawn with the site tokens. `og:image` is a relative path until the site has a domain; set it to the absolute URL before publishing.
- Still missing from this package: `malaria_dashboard_v3_8_4.html` and `projects/spy-ief/` (copy from the r7 handoff), the Render URL, the CV, the Poker screenshot.
- `site.css`: `.col.wide` is now capped at the viewport minus `--left`; the 920px figure column overflowed horizontally on project pages between about 960px and 1120px.

## v8.2 (2026-11-01) — every project page opens its dashboard
- Copied in from the r7 material: `malaria_dashboard_v3_8_4.html` (1.8 MB) and `projects/spy-ief/` (9.9 MB, with `offline.html`).
- Poker: the full Node app is not deployed yet (no Render service answers at `poker-analytics-suite.onrender.com` or `poker-risk-lab.onrender.com`). Until it is, the page links to the repo's own static publication artifact, copied unchanged from `poker-risk-lab/outputs/github-pages/` (built 2026-11-01 from commit 3fcb028) into `projects/poker-risk-lab/`: a redirect entry, `dashboard/index.html` (saved results, Chart.js inlined) and `case-study/index.html` + `validation.html`. The artifact is the repo's allowlist for public hosting; nothing else from that repo is on this site.
- `site.js` `LINKS`: `second` adds a companion page; `app` is an external live app that renders only once it holds a real `http(s)` URL, with the Render wake-up footnote attached to it. Fill `LINKS['bankroll-risk'].app` after deploying.
- Multi-Factor stays text-only by design (private internship work).
- Portrait replaced (new 800×800 crop).

- 2026-11-01, later: the Node app is live at `https://poker-analytics-suite.onrender.com/` (health check answers with commit 3fcb028). `LINKS['bankroll-risk'].app` now holds that URL, so the Poker page shows "Research overview / Case study / Interactive lab ↗" with the Render wake-up footnote. `projects/poker-risk-lab/case-study/index.html` resynced from the repo build whose footer lists the live URL; the rest of the artifact is unchanged. HANDOFF.md rewritten for v8.2.

## v8.3 (2026-11-02) — SPY/IEF atlas labels-2026-10-08
- `projects/spy-ief/` replaced by the accepted delivery `portfolio_delivery/public/projects/spy-ief/` (presentation revision labels-2026-10-08; `index.html` 0.88 MB, `offline.html` 8.2 MB, `assets/` unchanged; the delivery's `verify_delivery.py` passed 285 hashes before copying). The online page loads Plotly from `cdn.plot.ly/plotly-4.1.1.min.js`; the offline file embeds it.
- `details.js` SPY entry rewritten from the delivery's `project-card.json` and `PROJECT_COPY_EN.md`: tagline is the one-sentence conclusion (77.6% / 40.0% / 48.6%), sections are Methods, My part, Results, Scope and limitations. The opening "My part" block is replaced by the section for this project only (`contribution` removed, no `CONTRIBUTION` entry). Home summary for SPY/IEF is the card's `summary`. Links stay relative. Same change applied to the quant copy the same day.
- Not deployed anywhere yet.
- 2026-11-03: this folder is the data-science version of the site. The v8.3 copy rewrite (SPY home summary and the SPY entry in `details.js`) was reverted to the v8.2 wording, which reads as statistics and data work and uses the same figures (236/304, 10/25, 17/35, data through 2026-10-02). The labels-2026-10-08 atlas files stay. The quant version keeps its own copy.
- 2026-11-03: About, first paragraph: one sentence added on the China Everbright Securities (2025) and Guangdong Bozhong (2024–25) data internships, figures from the owner's resume (3M observations checked; 1M records reconciled, matching accuracy 95.6% → 98.4%).
- 2026-11-03: "Before UT I interned at Guangzhou Futures" (About paragraph and the About terminal tab) corrected to "In summer 2026"; the internship ran May–August 2026, per the resume.

## v8.4 (2026-11-06) — centred, full-width layout, matching the quant site
Layout only; copy, numbers and the design system (Plex, three sizes, no cards, no shadows) unchanged. Ported from the quant site's commits eda4739, 9ea8096, 976e8a8, 667f3f2 and 8ed7f29.
- `.wrap` (1248px, centred, side padding `clamp(20px, 8vw, 112px)`) replaces the left-offset `.col` / `.col.wide` for Projects, About, the footer and the detail pages; `.detail .wrap` is 1280px with `clamp(20px, 6vw, 86px)`. `--left` and `--wide` removed; `--col` stays for the terminal. Hero untouched.
- Detail page: exhibit and spec strip run the full wrap; from 1024px the reading block is two columns, `.lead` (question, conclusion, private note, sticky "On this page" contents with the current section highlighted) and `.text` ("My part" first, then the sections at a 39em measure, then the pager). Section headings carry `id="sec-<slug>"`; `#/<project>/<slug>` scrolls to a section (smooth when the page is already open, instant on a direct load; `scroll-margin-top: 96px`). `body.on-detail` while a detail page is open.
- Home: from 1024px a project row is `64px | title and summary | 260px`, with Project / Tools / Access in the third column (`.spec-row.compact` is now a direct child of the row). About is `h2` + `.grid`: a sticky facts list (`.facts`, every entry taken from the About spec sheet or the paragraphs, nothing new) beside the paragraphs; the first paragraph is `.lede`, 28px between paragraphs. The About spec sheet's five rows moved into the facts list unchanged.
- Keyboard: after an in-page navigation the project title (or, for "All projects", the Projects heading) takes focus; a direct load leaves focus alone, so no focus ring appears on arrival. Disabled hero tabs ignore Enter. Project years read at `--muted`.
- Checked at 1920, 1440, 1100, 1024, 900 and 375 wide, light and dark: no horizontal scroll, one column and no contents list below 1024px, ghost nav and side arrows clear of the content.
- 2026-11-06, later: every project page with a dashboard now opens with a screenshot of it that links to the live thing (the Render app for Poker, the hosted atlas or dashboard otherwise), with an "Open the …" label; `figure()` and the `.figure-link` rules ported from the quant site. Screenshots `images/spy-ief-atlas.jpg` (atlas overview) and `images/poker-risk-lab-app.jpg` (Risk Lab in the live app) copied from the quant site, where they were captured on 2026-11-03 from the same atlas delivery and the same Render service; alt texts carried over with them. The SPY data figure now follows its screenshot. Multi-Factor still has no exhibit.
- 2026-11-06: Poker screenshot alt text no longer quotes the figures shown in the capture; it describes the view only.
- 2026-11-06: Poker page copy. The one-sentence conclusion under the research question now states the three sources of error for the base scenario (simulation noise about ±1.13 points of the exact 7.17%, win rate 0.1%–83.3% plausible after 50,000 hands, return model 6.4%–20.3%; only the first shrinks with more computing). "My part" opens with the engine-update check (7.85% → 6.35% at the same seed, traced to new random numbers; the bridge correction raised risk on all 40 seeds, mean 7.12% against 7.17%). Every figure is quoted from the repo's case study and validation page as published in `projects/poker-risk-lab/`. Sections, strands and the spec sheet unchanged.
- 2026-11-07: `projects/poker-risk-lab/` checked against a fresh `npm run build && npm run build:pages` of the poker repo at c4bfec0 (2026-11-05, local HEAD, two commits ahead of GitHub): all four pages byte-identical, nothing to replace.

## v8.5 (2026-11-07) — Olist and the NAV workbench join the data-science version
- New project `olist-delivery-promises` (Promised Delivery Dates on Olist), first in the home order: public Olist orders, quantile promise versus mean, pre-registered matched comparison, late-risk ranking. Opens the project site `suzanneisgenius.github.io/olist-delivery-promises/` from the screenshot and the spec sheet. Copy, metrics, sections, "My part" and the screenshot `images/olist-delivery-diagnostics.jpg` carried over unchanged from the quant site (its `details.js` comment lists the repo files each number comes from).
- `quant-platform` page rewritten to the quant site's version, "Futures Factor Platform and NAV Risk Monitor": the factor platform plus the net-value risk monitor, with the demo workbench `suzanneisgenius.github.io/nav-risk-workbench/` (synthetic accounts, no firm data) linked from the screenshot `images/nav-risk-workbench.jpg` and the spec sheet. The private-material note stays on the home row and the page.
- Home order is now Olist, Malaria, SPY/IEF, Poker, Multi-Factor (five projects; crumbs and pager follow the array).
- 2026-11-07: hero line 2 is now "Data science for decisions, uncertainty included; applying for fall 2027". About lede and the terminal About tab open with the Olist result (quantile promise; the lower-loss model did not promise fewer days) before the older interests sentence; internship sentences unchanged. Facts list gains a "Public code" row linking the three public repositories.
- 2026-11-07: hero line 2 is now "Data science for decisions, uncertainty included; applying for fall 2027". About lede and the terminal About tab open with the Olist result (quantile promise; the lower-loss model did not promise fewer days) before the older interests sentence; internship sentences unchanged. Facts list gains a "Public code" row linking the three public repositories.

## v8.6 (2026-11-07) — written for a non-specialist reader
- Each project in `PROJECTS` carries three new fields: `question` (a plain-language question, shown under the title on the home page instead of the summary), `evidence` (one result to remember, with its scope stated: historical replay, interval includes zero, historical returns not a forecast, the more complete method gives the higher number, results stay with the firm) and `roleShort` (two sentences on responsibility and co-authors). `summary` stays in the data but is no longer rendered.
- Home row right column is now Role / One result to remember / Access; the tools list moved off the home page (it stays on the detail spec sheet). The right-column values are set in the sans face at 14px so they read as text; the result line is in ink, the role in grey. Project years now 13px like the index; Malaria and Bankroll show their original and extension years (2025–26).
- Detail page order: title → question, My part (short) and the one-sentence conclusion → exhibit → spec sheet → contents + "My part, in detail" + sections → pager. The contents list sits alone in the lead column and is hidden below 1024px.
- First-use explanations added in parentheses: quantile and pre-registered (Olist), ruin probability and Monte Carlo convergence (Poker), IC/ICIR (Futures), "intervals included zero" (SPY). Numbers unchanged.
- 2026-11-07: About rewritten as a full-width six-paragraph introduction, following the quant site's About (identity, experience, interests, the projects with Olist first, away from a screen, goal, email). Paragraphs run the full wrap. The facts column is gone; its rows (plus Public code) sit under the text as a three-row spec sheet. Facts carried over from the quant About (PokerStars Main Event May 2026, tied 27th of 20,210; DECA top 1%) and the resume.
- 2026-11-07: project pages are single-column again, at the full detail wrap, as the owner found the side column hard to read. The "On this page" contents is now one ruled line of links above the text (current section in ink, hidden under 760px) instead of a sticky sidebar; section routes and the scroll highlight are unchanged. The opening block (question, My part, conclusion) stacks in one column; the question keeps a 30em measure.

## v8.7 (2026-11-07) — project copy rewritten in the author's voice
- Every project page's tagline, sections, strands, validation caption and "My part" (plus `roleShort` and `evidence` on the home page) rewritten to state findings directly: first person and active voice where the work was hers ("I derived", "I calibrated", "I timestamp"), hedges removed where the claim is supported, every number and every caveat kept. Checked by comparing the multiset of numeric tokens before and after; the only additions are figures already elsewhere on the same page.
- AI-writing tells removed: em dashes in prose and table labels, "not X but Y" contrasts, one-line closers ("That discipline is the transferable result", "the credibility core"), passive "was evaluated / were kept" where the actor is known.
- Verified in the browser: Poker page renders the new copy, no console errors.

## v8.8 (2026-11-09) — repository housekeeping, learned from the quant repo
- Site published at `https://suzanneisgenius.github.io/xinrui-personal-portfolio/`; `og:image` already absolute, `og:url` and a canonical link added. Meta and OG descriptions now say data science (forecasting, statistics, risk analytics) and mention the dashboards; the em dash in the meta description replaced by a comma.
- Added `.nojekyll` (so Pages serves every file as is), `.gitignore` (`.DS_Store`, `.claude/`) and `HANDOFF.md`, which had been left out of the first upload.
- README opens with the live URL, a project-to-dashboard table and a pointer to the quant repository; the version history follows unchanged.
- Repository About (description and website) to be set in GitHub settings; the text is in HANDOFF §0.

## v8.9 (2026-11-11) — CV entry point, Olist model wording, About coursework and tools
- CV: a "CV ↗" link in the hero link row and a CV row in the About spec sheet, both pointing at `cv/Xinrui_Song_CV.pdf`. Both carry `hidden` in the HTML; `site.js` sends a HEAD request for the file on load and reveals them only when it answers, so the live site shows no dead link until the PDF is added. `cv/README.md` says what to put there.
- Olist: the home row's "My part" now names the three candidate policies (per-state quantile rule, linear quantile regression, gradient boosting), the conformal-style calibration, the logistic late-risk ranker and the 362 tests, all from the repository README. The screenshot caption and the late-risk metric note now say that the 34.2% / 3.4× in the screenshot is the project site's monthly-refit view (April to June 2018) and the 30.5% / 2.9× on the page is the earlier single time split, so the two no longer read as a contradiction. No number changed.
- About spec sheet: a Coursework row (Probability; Introduction to Stochastic Processes; Applied Statistics; Machine Learning; Elements of Data Science; Data Visualization; Linear Algebra and Matrix Theory; Real Analysis) and a Tools row (Python with pandas, NumPy, scikit-learn, statsmodels; R; SQL and DuckDB; Git; Tableau), both from the owner's resume. The Education terminal tab gets the same coursework line.
- Checked at 1373 and 375 wide: no horizontal overflow; CV links hidden without the file, shown with it.

## v8.10 (2026-11-12) — About rewritten as application material
- The six About paragraphs now read for a faculty reader: goal in the first paragraph (data scientist whose analyses people can act on and check), a paragraph on why the statistics and data science track rather than pure mathematics or finance, the three internships recast as what each made possible to decide (Bozhong reconciliation and its 95.6% → 98.4% matching accuracy, Everbright validation of 3M observations for downstream research, Guangzhou Futures platform and live-account risk dashboard), the projects as tests of one question, hobbies shortened, and a closing line pointing an application reader to the Olist page. Every figure was already on the site or in the owner's resume; nothing new was added. The spec sheet, the email line and the terminal About tab are unchanged.

## v8.11 (2026-11-24) — Olist page as a four-step story (sample for the other projects)
- New optional fields in `DETAILS`: `story` (four ruled rows: The problem, The surprise, The explanation, The recommendation; rendered by `story()` after the opening block, where it replaces the tagline) and `coreFigure` (`{ src, size, claim, alt, caption }`, rendered by `coreFigure()` before the dashboard screenshot, with the claim as its title). Pages without these fields render as before. CSS: `.story`, `.story-row`, `.figure.core`.
- Olist uses both. The core figure is the repository's own `documents/current/fig_days_vs_coverage_E.png`, copied unchanged to `images/olist-days-vs-coverage.png`. The closing section "Reflection" is now "What I would do with this": the recommendation first, two proposals to test on a new period, then the three habits.
- Home row: Olist's "One result to remember" is now the surprise (the model with 6.5% lower loss promised 1.22 more days; 97.1% against 96.2% coverage) instead of the quantile-versus-mean result, which moved into the story's first row.
- Figures used and their source in the Olist repository's verified claims (`AGENT_REVIEW/claims.json`): C05, C07, C08 (registered comparisons; +2.15 and +3.37 days against the retained rule), C10 (96.18% and 97.10% coverage), C11 (+0.900 / +0.311 / +0.006 = +1.217 days), C12 (6.5% lower uncalibrated pinball), C14 (65.5% for the mean), C20 (matched-coverage diagnostic: 16.60 against 17.20 days at 90%, 21.71 against 22.44 at 96.18%, hence "0.6 to 0.7 days shorter"); 21.4 against 24.4 days from `docs/manager_handoff.md`. No number is new to the project.
- Checked at 1024 and 375 wide: four rows, tagline gone, both figures load, no horizontal overflow.

## v8.12 (2026-11-24) — home project rows halved, thumbnails added
- Learned from a reference portfolio whose home page runs 474 words to this site's 1,168: its project list is one uniform block per project with a picture. The home rows here now hold the title, the question, one result line (25 words or fewer, 29 for SPY / IEF because the "not a forecast" caveat stays) and a one-line role taken from `role`. The long `roleShort` text is no longer on the home page; it still opens each project page as "My part". The projects section went from 512 words to 307.
- New optional `PROJECTS` fields: `thumb` (image shown at the right of the row from 1024px, under the text below that), `thumbFit: 'contain'` (keeps a chart uncropped; screenshots crop from the top left) and `evidenceLabel` (the futures row says "Scope", since its line states coverage and privacy, not a result).
- Thumbnails reuse existing images: the Olist core chart and the four dashboard screenshots. No new image files.
- The row labels use `.meta` (13px, muted) instead of the 11px faint `.spec-l`, which measured 1.84:1 against the page background.
- Shortened result lines keep their numbers and scope: Olist 19,950 orders, 6.5%, 1.22 days, 97.1% against 96.2%; Malaria 63 countries, −0.43%, −7.1% to +6.7%; SPY / IEF 236 of 304 and 10 of 25; Bankroll 40 seeds, 7.12% against 7.17%; Futures 54 contracts, eight factors.
- Checked at 1280 and 375 wide: five thumbnails load, no horizontal overflow.

## v8.13 (2026-11-28) — Education and Experience sections on the home page
- Reason: the Harvard SM in Data Science and the Yale S&DS master's applications (both due 2026-12-01) have no website field, so a reader arrives from the CV and looks for the academic record first. Home order is now Hero, Education, Projects, Experience, About.
- Education: one ruled row with the degree, graduation month, GPA 3.95 / 4.00 (from the owner's resume, new to the site), minors, certificate, and the eight courses already on the site grouped as Mathematics, Probability and statistics, Data science and computing. No course was added. The Education terminal tab gets the GPA too.
- Experience: three ruled rows (Guangzhou Futures, China Everbright Securities, Guangdong Bozhong), each with dates and title from the resume, one summary line and one or two bullets. Every number was already on the site: 54 futures, five sectors, eight factors; 3 million observations; 1 million records, 95.6% to 98.4%, 150-person team. Resume-only figures (25% to 45% coverage, about 60% fewer mismatches, 40 minutes to one or two) are not used.
- About spec sheet: the Degree, Graduation, Minors, Certificate, Coursework, "Summer 2026" and "Before that" items are gone because the two new sections carry them. Tools, Applying to, Public code, Email and CV stay. The About paragraphs are unchanged, so the internship paragraph still overlaps with Experience until the About rewrite is approved.
- Navigation: header pill adds Experience; the side list is Top, Education, Projects, Experience, About; `spyTargets` follows. A header link clicked on a project page now lands on its home section (before, only Projects did; the others returned to the last scroll position).
- CSS: `.cv-list`, `.cv-row`, `.courses`. Ruled rows with the date in a 200px left column from 760px, stacked below that. No cards.
- Open against the resume, left as the site had them: graduation "December 2026" (resume: Jan 2027; the owner confirmed December 2026 on 2026-11-29, so the resume is what changes), "Minors: Statistics; Data Science" (resume: one minor, Statistics and Data Science), PokerStars "tied for 27th" (resume: tied 24th).
- Checked at 1280 and 375 wide: four rows render, no horizontal overflow, scroll-spy marks Experience in both navs.

## v8.14 (2026-11-29) — whole-repository audit: numbers against sources, links, rendering, contrast
Method: every quoted number was checked against the project's own material (Olist repository `outputs/` and `AGENT_REVIEW/claims.json`; the SPY/IEF atlas's embedded `research-data`; the malaria dashboard's embedded results; the poker project's published case study and its CHANGELOG). All local file references and external links were requested. All six routes were loaded at 1280 and 375 wide in both themes and scanned for overflow, broken images, duplicate ids, heading order and text contrast.

Verified with no change: SPY/IEF (6 claims), Malaria (6 claims), and 11 of 13 Olist claims. All links answer (LinkedIn refuses automated requests, as expected; the CV file is still absent and its links stay hidden).

Corrected, Olist (`assets/details.js`):
- "2.9× a random pick" is now "3.1×". The top-10% lift on the single time split is 3.06 (`docs/diagnostics_page/data/risk_budget.json`, frozen logistic); 2.9 was average precision over the late rate, a different metric, and sat beside the refit's 3.4×, which is a top-10% lift.
- Rounding down no longer reads "with no loss of coverage". On the evaluation orders coverage fell from 96.18% to 95.51% (linear) and from 97.10% to 96.66% (gradient boosting) (`outputs/e1/posthoc_m4/rounding_rules.csv`). The text now says one day shorter for 0.4 to 0.7 points of coverage, and the methods say what the floor identity gives: rounding down covers exactly the orders the continuous bound covers.
- "Lead over the state rule from 0.32 to 1.32 days" now names its reference (the state rule given the same calibration shift) and adds that against the retained rule gradient boosting still promised 2.37 more days, and that the post hoc figure has no interval.
- The Olist comparison note gives the coverage difference behind "within tolerance" (94.9% against 95.7%, tolerance one point); the quantile-versus-mean note says it is one constant promise with the quantile taken from the same orders.
- New in Methods: the quantile derivation in three sentences, the calibration guarantee (n = 17,056, k = 15,352, k/(n+1) about 90.00%, exchangeability not asserted for the evaluation period), both from the repository's mathematical note. The Open row links the main report, the math note and the code.

Corrected, Bankroll Risk Lab (`assets/details.js`): three passages still quoted figures the project retired in 2026-10 (its CHANGELOG: ×1.44 and ×1.20 came "from an earlier quick scenario"; "the convergence study is described without a slope"). Strand 01 now gives 6.76% without and 7.12% (s.e. 0.08 points) with the bridge correction over 40 seeds, against the exact 7.17%. Strand 02 gives the ±1.13 points of a single 2,000-path run in place of the −0.55 slope. Strand 04 and the Findings sentence give 6.4%, 7.3%, 20.3% (×2.87), 11.7% and the narrowed-step 6.8% and 7.1%, all from the published case study.

Not resolved, Bankroll (needs the owner or the poker repository, `~/poker-analytics-private`): the four metric tiles, strand 03, the validation table and the Findings paragraph still carry an older scenario that the project's published pages no longer state: "2.0M paths", [6.6%, 7.7%], 0.108, 0.068, 27.3%, 37.4%, ×1.37, 30.2%, 1.86 bb/100, 0.9% to 97.3%. One of them is inconsistent as written: a binomial 95% interval at 7.2% from 2.0M paths would be about ±0.04 points, and [6.6%, 7.7%] is ±0.55 (about 8,500 paths). Either find the run behind each figure or replace the block with the case study's numbers.

Added qualifiers from the sources: SPY/IEF stress days are ranked within each period; Malaria says one of the 13 comparisons showed clearly higher error with ITN and that eight of the 13 are exploratory.

Accessibility and polish: every text use of `--faint` (1.84:1 on the page, 2.20:1 in the dark theme) now uses `--muted`: spec-sheet labels (also 11px to 12px), the side section list, the project-page side-arrow numbers. Page titles use "|" in place of a dash. The two Tools lists (terminal tab and About) are now the same list. Code links on the Bankroll and Futures pages.
- Checked after the changes at 1280 and 375 wide, light and dark: no horizontal overflow, no broken images, no duplicate ids on any of the six routes.

## v8.15 (2026-11-29) — About cut from 510 to 285 words
- Four paragraphs: who and goal; why statistics and data science (and why not financial engineering); what the projects test; one line on interests. The internship paragraph moved to Experience in v8.13; the "if you are reading this for an application" paragraph and the DECA sentence are gone. The owner had asked to adjust the draft and had not yet said how, so this is its own commit: `git revert` it to get the v8.10 text back.

## v8.16 (2026-11-29) — four projects on the home page; the internship page moves under Experience
- Home order is now Olist, Malaria, Bankroll Risk Lab, SPY / IEF, so the two statistics projects lead and the finance study comes last. Reason: statistics and data science readers (Harvard SM in Data Science, Yale S&DS); before, three of five listed projects were finance or poker.
- The Futures Factor Platform and NAV Risk Monitor page stays at `/#/quant-platform` but leaves the project list: its results belong to the firm, and the same internship is already the first Experience row. That row now ends with a link, "How the two systems work".
- New `PROJECTS` field `unlisted: true`: the page is left out of the home list, the 01/04 numbering, the side arrows and the pager. Its crumbs read "Internship" and "Back to Experience", and the header marks Experience as current. `LISTED` in `site.js` is the filtered list.
- No copy or number changed.
- Checked at 1280 and 375 wide: four rows numbered 01 to 04, pager and arrows cycle through the four, the internship page has no pager, "Back to Experience" lands on the section, no horizontal overflow, no console errors.

## v8.17 (2026-12-01) — public site separated from the source repository
- Live address becomes `https://suzanneisgenius.github.io/` (user site repository `Suzanneisgenius.github.io`). `og:url`, the canonical link and `og:image` point there.
- `tools/build-public.sh` copies an allowlist (index.html, assets, images, projects, the malaria dashboard, .nojekyll, a CV PDF if present) into the public folder; notes and history stay in the private repository.
