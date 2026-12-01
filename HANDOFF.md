# HANDOFF — Xinrui Song application site (data-science version, v8.15, 2026-11-29)

## Start here (handoff of 2026-11-29, written for the next session)

Since 2026-12-01 (Harvard portfolio "Upload Link" field): the public site moves to `https://suzanneisgenius.github.io/`, served from a separate public repository `Suzanneisgenius/Suzanneisgenius.github.io` that holds only the files the site serves (local folder `~/xinrui-site/deploy/Suzanneisgenius.github.io`, commits under GitHub's no-reply email `180459943+Suzanneisgenius@users.noreply.github.com`, no history of edits). `xinrui-personal-portfolio` becomes the private source repository (notes, version history, this handoff); once private, its old Pages address stops working. To publish a change: edit here, `sh tools/build-public.sh`, then commit and push in the public folder. Never copy HANDOFF.md, docs/ or tools/ there.

State. Source of truth is this folder, `~/xinrui-site/xinrui-site-v8/site-v3` (not a git repository). The clone that gets pushed is `~/xinrui-site/repo-check/xinrui-personal-portfolio` (remote `Suzanneisgenius/xinrui-personal-portfolio`, GitHub Pages from main). The owner pushed v8.11 to v8.15 on 2026-11-29 and the live site was checked to show v8.15; anything committed after d90cfb6 is not yet pushed (v8.16 and the handoff note before it).

Loop. Edit here; `rsync -a --exclude .git --exclude .DS_Store ./ ~/xinrui-site/repo-check/xinrui-personal-portfolio/`; commit in the clone with `git -c user.name=Suzanneisgenius -c user.email=suszanee@utexas.edu commit` and no `Co-Authored-By` or "Generated with" lines. The owner pushes herself (`cd ~/xinrui-site/repo-check/xinrui-personal-portfolio && git push origin main`) unless she says "直接推". Never sync anything into `~/Xinrui-Portfolio` (the quant site).

How she works. She writes in Chinese and wants replies in Chinese; site copy is English. Proposals are listed first and she approves by number ("我先审批才能修改"); defect fixes found in an audit may be applied and reported. Never invent a number; keep scope and caveats; firm material stays private; her email is private.

Why now. Harvard SM in Data Science and Yale S&DS master's applications are due 2026-12-01. Neither has a website field; readers arrive from the CV. That is why Education (with GPA) sits right under the hero.

Open items, in order of risk:
1. Bankroll page, unverified older block. The metric tiles, strand 03, the validation table and the Findings paragraph quote a scenario the project's published pages no longer state ("2.0M paths" with a [6.6%, 7.7%] interval is inconsistent as written). Details and the list of figures: `docs/VERSION-HISTORY.md`, v8.14. Sources: `projects/poker-risk-lab/case-study/index.html` here, and `~/poker-analytics-private` (CHANGELOG.md, `tests/`, `checks/`). Ask the owner before replacing the block.
2. Resume against site. The owner confirmed graduation is December 2026 (the resume said Jan 2027, so the resume changes). Still open: one minor or two ("Minor in Statistics and Data Science" on the resume, "Minors: Statistics; Data Science" here), PokerStars rank (resume "Tied 24th", site "tied for 27th"), LinkedIn slug (resume `xinrui-song`, site `xinrui-song-bba659338`), Bozhong "3 to 5 datasets" on the resume.
3. Coursework. Harvard asks for calculus, linear algebra, differential equations, probability and inference, a programming language and basic CS. The Education block lists eight courses and has no calculus, differential equations or CS course. Add only what the owner names.
4. About. v8.15 applied the compressed draft although she had said "我要调整" without saying what. If she objects, revert that one commit.
5. Proposals made for Harvard / Yale on 2026-11-29: (1) make the Olist code authorship explicit (AUTHORSHIP.md: she implemented the scoring code, tests and simulations), (2) course numbers and fall 2026 courses in Education, (3) add the SAMMPRIS stent and stroke project from the resume (R, two-proportion test, Cox model). Items 4 and 5 of that list were approved and done as v8.16. Items 1 to 3 wait: 2 and 3 need facts from the owner. Not approved earlier: hero and navigation simplification; rewriting the four Olist story rows; the four-step story for the other projects.
6. Owner-only: push of later commits; a public CV at `cv/Xinrui_Song_CV.pdf` (links appear by themselves); repository About text on GitHub.

Verified on 2026-11-29: numbers for SPY/IEF, Malaria and Olist against their sources; all links and local files; six routes at 1280 and 375 wide in both themes. Not verified: keyboard focus landing on a section heading after a header link (the preview pane cannot hold focus), and the Bankroll block in item 1.

Tools that helped. Local server: `python3 -I -m http.server 8010 --directory <this folder> --bind 127.0.0.1`. After editing `assets/*`, refetch with `cache: 'reload'` before reloading. `node --check assets/site.js assets/details.js`. The Olist repository clone for number checks is `~/xinrui-site/repo-check/olist-delivery-promises`.

Everything below this line is the older handoff text, kept for the design rules and history; where it disagrees with this section, this section wins.

---


Read this before changing anything. Static site, no build step, no dependencies. Then read `docs/SKILL-minimal-portfolio-design.md` for the design system behind it.

## 0. State of this package

2026-11-09: the site is live from the repository `Suzanneisgenius/xinrui-personal-portfolio` at `https://suzanneisgenius.github.io/xinrui-personal-portfolio/` (GitHub Pages, main branch, repository root). Repository About text, set by hand in the GitHub settings:

- Description: `Xinrui Song: data science portfolio site. Projects in delivery-time forecasting, public-health surveillance, bankroll risk and market research, each with its dashboard.`
- Website: `https://suzanneisgenius.github.io/xinrui-personal-portfolio/`

Packaged 2026-11-08 for upload to GitHub by the owner. Serve the folder root as the site (GitHub Pages: repository root or `/docs`, no build step). Five projects, centred full-width layout, single-column project pages, About as a full-width introduction. `docs/VERSION-HISTORY.md` holds the version history (moved out of README.md on 2026-11-11); sections 10 to 13 below record what changed after the original v8.2 text of this document. The 2026-11-01 state described next is kept for reference.


Everything a reader can click now works from this folder alone:

- Malaria, SPY/IEF and Poker project pages each open their dashboard from the spec sheet's "Open" row. Poker opens three things: the static research overview, the case study, and the live interactive lab on Render. Multi-Factor is text only, on purpose.
- Favicon, Apple touch icon and an OG image are in place. The r7 renderer bugs (dead fields, middle-dot strings, SPY key numbers hidden, figure column overflowing at 960–1120px) are fixed.
- Verified locally on 2026-11-01 at `http://127.0.0.1:8010`: every "Open" target returns 200, the Poker page shows "Research overview / Case study / Interactive lab ↗" with one footnote about Render wake-up, no console errors. The Render service answered `/api/health` with `{"ok":true, "commit":"3fcb028…"}`; a cold start took about 21 s.

Not done, and only the owner can do it: §5 below. This folder is not a git repository; the clone that gets pushed is `~/xinrui-site/repo-check/xinrui-personal-portfolio` (see "Start here" at the top).

Run locally: `python3 -m http.server 8000` from this folder, open `http://127.0.0.1:8000/`.

## 1. What this is

A personal site for graduate applications. Readers are admissions committees and potential advisors. Its job: show five projects with the question, data, my part, method, result with uncertainty, and limits. Some project code and data are private; the site presents method and results only.

## 2. File map

| File | Role | Touch? |
|---|---|---|
| `index.html` | Shell: head (title, description, OG tags, icons), header, hero + terminal templates, project list root, About, footer | Yes |
| `assets/site.css` | All tokens and layout. Colors at the top of the file | Yes |
| `assets/site.js` | `PROJECTS` (home order, year, type, role, summary, tools), `LINKS` (each project's entry points, see below), `CONTRIBUTION`, detail renderer, hash router, terminal typing, ghost nav | Yes |
| `assets/details.js` | Project copy carried over from r7: title, headline, tagline, chips, metrics, sections, strands, validation | Edit text only; keep numbers and caveats exactly |
| `assets/spy-figure.js` | Real SPY/IEF chart as an HTML string (472 KB, deferred) | No |
| `images/portrait.jpg` | 800×800 portrait (replaced 2026-10-31) | Replace only with a square photo |
| `images/malaria-overview-v3_8_4.jpg` | Malaria dashboard screenshot, the exhibit on that page | No |
| `images/favicon-32.png`, `images/apple-touch-icon.png`, `images/og.png` | Icons and the 1200×630 share image, drawn with the site tokens, text only | Redraw only if the name or tokens change |
| `malaria_dashboard_v3_8_4.html` | Malaria dashboard from r7 (1.8 MB, self-contained) | No |
| `projects/spy-ief/` | SPY/IEF atlas, delivery revision labels-2026-10-08 (2026-11-02): `index.html`, `offline.html` (download), `assets/` (9.9 MB). Online page loads Plotly from CDN | No. Replace the whole folder from a new delivery, then re-sync the SPY entry in `details.js` |
| `projects/poker-risk-lab/` | The poker-risk-lab repo's own static publication artifact, copied unchanged from its `outputs/github-pages/`: redirect `index.html` → `dashboard/`, `dashboard/index.html` (saved results, Chart.js inlined), `case-study/index.html`, `case-study/validation.html`, two licence files | No. Rebuild in that repo (`npm run build:pages`) and recopy; never copy anything else from it |
| `docs/SKILL-minimal-portfolio-design.md` | The design system as a reusable skill | Read first |
| `README.md` | Short public readme: live link, project table, pointers | Keep short |
| `docs/VERSION-HISTORY.md` | Version history, v4 to the current release | Append one entry per change |

`LINKS` in `site.js`, one object per project id: `dashboard` (page served by this site) + `dashboardLabel`; optional `second` (companion page), `offline` (downloadable file, rendered with `download`), `app` (external live app, rendered with ↗ only when it holds an `http(s)` URL) and `hint` (becomes the footnote attached to `app`). Projects without `dashboard` get no "Open" row. Key numbers from `details.js` render only when `d.metrics` exists and `d.actions` is unset.

Routes: `/` home; `/#/<id>` project page (`olist-delivery-promises`, `health-dashboard`, `spy-ief-research-atlas`, `bankroll-risk`, `quant-platform`); `/#/<id>/<section-slug>` scrolls to a section; `/#t/about`, `/#t/education`, `/#t/contact` open a hero terminal tab; `/#projects`, `/#about` scroll.

## 3. Design system (do not drift)

Sources: reference 01 (TAO, architecture portfolio) for typography, project template and ghost nav; reference 02 (pepper) for the header and motion discipline; reference 03 (Liyi Zhou) for the hero formula and the terminal; reference 04 (website-zero-to-live) for the project-page sections and the privacy boundary. Full notes live in the Claude Project "个人网页制作" under `参考分析/` and `设计方案-v1.md`; the distilled version is `docs/SKILL-minimal-portfolio-design.md`.

Type. IBM Plex Sans 300/400/500 and Plex Mono 400 from Google Fonts. Three sizes plus one meta size:
- `.t1` 56px/300 (name, project title); 38px on mobile
- `.t2` 28px/300 (section titles, project-row titles, research question, body h2)
- body 17px/400, line-height 1.6, max 34em
- `.meta` / `.mono` 13px mono, muted
Hierarchy comes from size and grey, never from bold. No all-caps labels, no middle-dot strings, no → on links, external links carry ↗ via `.ext`.

Color. `--paper #F6F7F5`, `--ink #1C1F1D`, `--muted #6A716C`, `--faint #B4BAB6`, `--line #DDE2DE`, `--accent #1F3A5F`. Accent appears only on link hover and the terminal caret. Dark theme exists (`html[data-theme="dark"]`), toggled from the header pill, stored in `localStorage`. Terminal: `#0F1117` / `#E6E7EB` / links `#8AB4F8` / prompt `#6CFF6C`. It is the only dark block on the site.

Layout. Hero is centred. Everything below sits in a 680px column offset from the left by `--left` (`clamp(20px, 12vw, 200px)`), 920px for figures (`.col.wide`, capped at the viewport minus `--left`). Section spacing 112px desktop, 72px mobile. No cards, no shadows on content, no rounded boxes except the header pills, the portrait and the terminal.

Header (from 02). Fixed, three parts: brand pill left, centred pill nav (Projects / About / Contact, real anchors, current section highlighted), dark "Email me" pill right with the theme toggle inside. Pill nav hides under 760px.

Ghost nav (from 01). Fixed right-edge list of section names in `--muted` (was `--faint` until v8.14), current in `--ink`, desktop ≥1100px only, home view only.

Hero (from 03). Portrait → name → two lines → one row of links. About / Education / Contact open the terminal under the row and type their content (4 ms per character, newline pause 24 ms, other links disabled while typing, switching cancels the run). Content lives in three `<template>` blocks in `index.html`; the script types the plain text then swaps in the HTML so links work. Static under `prefers-reduced-motion`.

Spec sheet (the one fact component, site-wide). `.spec` > `.spec-row` > `.spec-item` (`.spec-l` label 12px mono muted since v8.14, `.spec-v` value 14px mono ink; `.num` values 20px sans light). Ruled by 1px lines above and below. Used in: project page (Project / Tools / Open, then key numbers; notes become numbered footnotes in `.spec-notes`), home rows (`.spec-row.compact`: Project / Tools / Access), About (Degree / Graduation / Minors / Certificate / Applying to).

Project page order (01 template + 04 sections). Crumbs `03 / 04` + All projects → title → subtitle → exhibit (real figure if the project has one) → spec sheet → research question in `.t2` → "My part" at body size → summary in muted → the six sections from `details.js` (Poker: four error strands after Methodology, cross-validation table after Validation) → pager. Fixed side arrows with neighbour numbers on desktop.

Motion inventory, complete. Terminal typing; title and link colour on hover (200 ms); pill hover background. Nothing else moves. No scroll-reveal, no particles, no parallax, no count-ups.

## 4. Content rules (from 04 and the r7 handoff)

- Never invent numbers, awards, screenshots or results. Where a figure is unknown, say so or leave it out.
- Keep caveats attached to numbers: the Malaria −0.43% carries its 95% CI; the Poker 7.2% and 37.4% are different scenarios, not a rise; SPY/IEF lines are return indices, not prices; recent correlations have intervals that include zero.
- Hidden links, `noindex` and robots are not access control. Private project material does not go on the site; the Multi-Factor page describes method only. From the poker repo, only `outputs/github-pages/` may be hosted here (its `GITHUB_PAGES.md` is the allowlist).
- Public contact is the Gmail address and LinkedIn. No phone, no home address.
- Copy voice: short sentences, plain verbs, student-authentic. Run new prose through the humanizer check: no "not X but Y", no one-line closers, no triads for rhythm, no em dashes, no "showcase / leverage / passionate / journey".

## 5. Before publishing — fill or confirm (owner only)

1. GitHub profile URL `github.com/Suzanneisgenius` (appears in `index.html` twice and the contact template). Confirm.
2. Project years in `PROJECTS`: 2026 / 2024–26 / 2026 / 2025 were inferred from the r7 handoff. Confirm.
3. CV: add a public version (no phone or address) at `cv/Xinrui_Song_CV.pdf`. The `CV ↗` links in the hero row and the About spec sheet exist since v8.9 and appear by themselves once the file answers; nothing else to wire up.
4. Poker screenshot: when available, set `DETAILS['bankroll-risk'].screenshot` and `screenshotAlt`; the exhibit slot renders it automatically.
5. Multi-Factor: done 2026-11-07; the page shows the demo workbench screenshot (synthetic accounts) and links it.
6. Hero line 2 wording and the About paragraphs are drafts; edit in `index.html`.
7. `og:image` in `index.html` is a relative path; make it the absolute URL once the site has a domain.
8. Poker repo housekeeping (outside this folder): local `main` of `~/poker-analytics-private` is one commit ahead of `origin/main` (7b35a0a, lowers the Render work ceiling and records the live URL). Pushing it redeploys the service. The live service currently runs 3fcb028, the same commit the static artifact here was built from.
9. Optional trims: Poker "My part" is nine sentences; three or four would read better. Poker spec sheet has four footnotes; two would do.

Done since v8: the Render URL (was `[RENDER_URL]`, now `LINKS['bankroll-risk'].app`), favicon and OG image, the two r7 dashboards copied in, the portrait.

## 6. Pre-publish checklist (from 04)

Mobile 390px and desktop 1440px; keyboard focus visible on every link and the theme toggle; no horizontal overflow; deep links `/#/bankroll-risk` and `/#t/contact` work after refresh; images and fonts load; `<title>` and `<meta name="description">` present; favicon and OG image present; the Render link wakes and the dashboards open.

Status 2026-11-01: overflow fixed and rechecked; deep links, icons, meta, dashboards and the Render link verified in a desktop browser at 127.0.0.1. Re-run the 390px pass and the keyboard-focus pass on the final host before announcing the URL. The r7 atlas had two `<img>` elements with an empty `src`; in the labels-2026-10-08 atlas (2026-11-02) those two images carry `data-src` and load on demand, no empty `src`.

## 7. Removed on purpose from r7 — do not bring back

Particle background, scroll-reveal on sections, stat tiles (06 / 3.95 / 04), evidence-ledger matrix, certificate wall, stack cards, "XS" hero card with quote, decorative motifs (playing cards, candlesticks, map), preview banner, `[FILL]` placeholders, BI dashboard and Weather app as projects (now one sentence in About), Fraunces / Inter / JetBrains Mono (replaced by Plex), the random-walk hero canvas tried in v4.

## 8. What changed between v8 and v8.2

Details per version are in `README.md` (v8.1, v8.2). In short: renderer and copy fixes that needed no new material; icons and OG image; the `.col.wide` overflow; the two r7 dashboards and the poker static artifact copied in; `LINKS` generalised so each project declares its own entry points; the live Render URL filled and the poker case-study page synced to the repo build that lists it; new portrait.

## 9. Working notes for the next session

- Where things live. Site: `~/xinrui-site/xinrui-site-v8/site-v3` (this folder). r7 source material, including the two dashboards: `~/Desktop/portfolio准备材料/`. Poker repo: `~/poker-analytics-private` (remote `github.com/Suzanneisgenius/poker-risk-lab`; `render.yaml` service `poker-analytics-suite`, free plan; `npm run build:pages` rebuilds `outputs/github-pages/`).
- Two sites. This folder is the data-science version. The quant version is a separate project at `~/Xinrui-Portfolio` (its own git repo, GitHub Pages), maintained independently since 2026-11-03; never sync copy or files between the two.
- Commits. This folder is not a git repository. If one is created, commit messages carry no `Co-Authored-By` line and no "Generated with" footer. The owner asked for this explicitly.
- Skills. For UI edits here use the project's own rules above (the owner's global instructions map "edit UI in an existing project" to `ui-ux-pro-max`, with the project's design rules taking priority). Do not run a redesign skill on this site unless asked by name.
- Preview. `~/xinrui-site/.claude/launch.json` defines a `python3 -I -m http.server 8010` config. If the app's preview tool ignores it and starts something else, serve by hand in the background: `python3 -I -m http.server 8010 --directory <this folder> --bind 127.0.0.1` and open `http://127.0.0.1:8010`.
- Browser cache bites after editing `assets/*`: run `await fetch('/assets/site.js', {cache: 'reload'})` (and the other changed files) before `location.reload()`.
- Syntax check after editing scripts: `node --check assets/site.js assets/details.js`.
- The Poker "Interactive lab" link and its footnote appear only because `LINKS['bankroll-risk'].app` holds an `http(s)` URL. Empty the field and both vanish; no other edit needed.

## 10. Layout since v8.4 (2026-11-06)

§3 "Layout" above described the left-offset 680px column; since v8.4 the content below the hero is centred in `.wrap` (see README v8.4 for the rules). The design system itself is unchanged. The project page now reads: crumbs → title → subtitle → exhibit → spec sheet → two columns (lead: question, conclusion, private note, contents; text: My part, sections, pager). About is a facts list beside the paragraphs; the About spec sheet is gone, its rows live in the facts list.

## 11. Five projects since v8.5 (2026-11-07)

Olist (`olist-delivery-promises`) leads the list: it is the data-science centrepiece. The Multi-Factor page now also covers the NAV risk monitor and links the public demo workbench; the firm's data and code remain off the site. Both pages and their screenshots are shared with the quant site (`~/Xinrui-Portfolio`), copied once, maintained separately from here on. The two external links (`suzanneisgenius.github.io/olist-delivery-promises/`, `suzanneisgenius.github.io/nav-risk-workbench/`) are GitHub Pages sites of their own repositories.

## 12. Reading order since v8.6 (2026-11-07)

Written for an admissions reader who is not a specialist. Home row: title → plain question → right column Role / One result to remember / Access. Detail page: title → question + short My part + one-sentence conclusion → exhibit → spec sheet → contents, "My part, in detail", sections. `PROJECTS[].question`, `.evidence` and `.roleShort` hold the plain-language copy; each `evidence` states its own scope and must never read as a real-world improvement the author caused. Technical terms get a parenthetical the first time they appear on a page; the term itself stays.

## 13. No side column on project pages (2026-11-07)

The lead/text split from v8.4 is gone: project pages read top to bottom in one column at the full wrap, like About. The contents list is a single ruled line above the sections. Keep it that way; the owner asked for no sidebars on project pages.

## 14. Four-step story block (v8.11, Olist only so far)

A project page may carry `story` and `coreFigure` in `DETAILS` (see `docs/VERSION-HISTORY.md`, v8.11). The order on such a page is: question, My part, the four story rows, the core figure with its claim as title, the dashboard screenshot, the spec sheet, then the sections as evidence. Rules for filling them in:

- The four rows are The problem, The surprise, The explanation, The recommendation. One to three sentences each, numbers in `<strong>`, every number already verified elsewhere on the page or in the project's own records.
- The recommendation states its scope (historical replay, one period, country-level data) in the same row. It never replaces the "What the analysis cannot show" section, which stays.
- The core figure is one chart that makes the claim, taken from the project's own outputs. The dashboard screenshot stays below it as the way in to the live thing.
- The home row's "One result to remember" should be the surprise, with its scope.
- Not yet done for Malaria, SPY/IEF, Poker and the Futures page. Candidates: Malaria `fig3_two_primary_estimates.png` (delivery package, `portfolio/figures/`), SPY's existing data figure, Poker's convergence chart.

## 15. Home rows since v8.12
Each home row is title, question, one result line, one role line and a thumbnail. Keep the result line at 25 words or fewer with its scope (sample, period) in the sentence, and keep any caveat that exists nowhere else on the site. The long role text belongs on the project page ("My part", from `roleShort`). A new project needs `role`, `evidence` and `thumb`; use `thumbFit: 'contain'` when the thumbnail is a chart.

## 16. Education and Experience since v8.13
Home order: Hero, Education, Projects, Experience, About. Both new sections are static HTML in `index.html` (`.cv-list` > `.cv-row`), not rendered from `site.js`. Rules: Experience numbers must already be on the site or be cleared by the owner (firm material stays private); titles and dates follow the resume; coursework lists only courses the owner has confirmed. The About spec sheet no longer repeats degree, coursework or internships. Three facts differ between the site and the resume and wait for the owner (graduation month, one minor or two, PokerStars rank); see the v8.13 entry in `docs/VERSION-HISTORY.md`.

## 17. Home list since v8.16
Four listed projects: Olist, Malaria, Bankroll Risk Lab, SPY / IEF. The internship page (`quant-platform`) carries `unlisted: true` and is reached from the first Experience row. A new project page that should not be in the list gets the same flag; everything that numbers or cycles projects uses `LISTED`.
