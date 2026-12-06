# Tasks

Running checklist for the portfolio site, the blog, and the individual tools.
Update as you go — ask Claude Code to tick things off and add new ideas here
at the end of a session.

## Portfolio site
- [x] Homepage design mockup (hero, tool showcase, blog, about, footer)
- [x] Badge wording decided ("IT Ops Manager · LGV Driver · Fixer")
- [x] Build homepage in Claude Code (static HTML/CSS/JS)
- [ ] Real profile photo / headshot
- [x] CV file for download (assets/cv/nick-williams-cv.pdf, "Portfolio Style" CV, added Dec 2026)
- [x] Set up Markdown-based blog templating
- [x] Choose hosting — went with GitHub Pages (same as the other projects); Netlify/Vercel configs are in the repo too if that changes
- [ ] Choose and connect domain
- [ ] Add AdSense snippet
- [ ] Add basic analytics
- [x] Deploy live — rndnick.github.io/nick-williams-portfolio/

## Blog posts
- [x] "Why I built a trailer coupling checklist app"
- [x] "From IT Ops Manager to LGV driver: the tools I wish I'd had"
- [x] "Building a subnet calculator in one evening with Claude Code"

## IT Ops tools
- [x] Subnet & CIDR Calculator — live at tools/subnet-calculator/, client-side only (no data leaves the browser)
- [x] Password Policy Generator — live at tools/password-policy-generator/, generates a copyable/downloadable plain-English policy doc, client-side only
- [x] IT Asset Tracker — live at tools/asset-tracker/, data stored in the browser (localStorage) with CSV export and JSON backup/restore
- [x] Starter & Leaver Checklist Builder — live at tools/starter-leaver/, pick the systems and kit, get a dated tick-off checklist (starter or leaver, with a sensitive-exit mode), notes per task, print, copy as text, CSV, saved in the browser; `?example` opens a demo for the card screenshot
- [x] Email & DNS Health Checker — live at tools/email-dns-checker/, looks up a domain's MX, SPF (with lookup count), DKIM (common selectors or one you give), DMARC, MTA-STS, TLS-RPT, nameservers, DNSSEC, CAA and web records over DNS-over-HTTPS (Cloudflare, Google as back-up), each explained in plain English with what to fix first; copy report, shareable `?domain=` link; `?example` shows a made-up domain for the card screenshot
- [x] IT Service Desk — live demo at tools/it-helpdesk/ embeds the real DeskFlow app (it-helpdesk repo) in a wide browser frame; built from the TradeFlow CRM shell

## Driving tools
- [x] Trailer Coupling Checklist (BLACK method) — live at https://safecouple.app, homepage card links there
- [x] Tachograph Break Calculator — live at tools/tachograph-calculator/, live driving/break timer against EU/GB drivers' hours rules, state persisted in the browser
- [x] Working Time Directive Calculator — live at tools/wtd-calculator/, daily working-time log with 48h weekly average, break entitlement and night-work checks, state persisted in the browser

## Business tools
- [x] Tradesman CRM — live demo on the portfolio embeds the real TradeFlow app (trade-crm repo); homepage card positions it as bespoke/paid, not free
- [x] Job Quote Calculator — live at tools/job-quote-calculator/, live quote builder (line items, markup, optional VAT/deposit) with print-to-PDF and copy-as-text, one-shot (no saved history, by design — the Tradesman CRM covers record-keeping)
- [x] Self-Employed Tax Estimator — live at tools/tax-estimator/, estimates Income Tax (rest-of-UK/Scotland bands) and Class 4 NI on profit, accounts for other taxable income when stacking bands, client-side only
- [x] CIS & Invoice Tool — live at tools/cis-invoice/, invoice builder with CIS deduction (20/30/0%), VAT or domestic reverse charge, saved invoices with status, tax-year CIS totals and CSV export; shares quote.css with the Job Quote Calculator; `?example` fills a demo invoice for the card screenshot; rules checked against GOV.UK Dec 2026
- [x] StageFlow Project Planner — live at https://rndnick.github.io/stageflow/ (repo RNDnick/stageflow), PRINCE2-style planner with a simple backlog mode; card on the v2 portfolio site

## Side projects
- [x] SubsPaid — live at https://subspaid.com, featured in its own "Side project" section on the homepage (wide card with screenshot)

## New tool ideas
Tracked in StageFlow's **Tool roadmap** project (https://rndnick.github.io/stageflow/#/p/ex_roadmap/work),
not in this file. Its data lives in the browser, so export it from StageFlow's Settings
when you want a copy, and tell Claude Code when a tool is finished so the site cards,
command palette and screenshots get added. The first three to build are the CIS and invoice
tool, the drivers' hours planner and the starter/leaver checklist builder.

## Ideas / not yet scoped
- [ ] Car how-to videos (ties into the "Fixer" angle now that badge wording's confirmed)
