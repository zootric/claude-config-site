---
name: make-pdf
version: 1.0.0
description: |
  Convert a Markdown document to a publication-quality PDF. Proper 1-inch margins,
  page breaks, page numbers, cover page, running headers, clickable table of
  contents, curly quotes, and optional DRAFT diagonal watermark.
  Use for proposals, reports, SOWs, invoices, and client deliverables.
  Triggers: "make pdf", "export pdf", "convert to pdf", "generate pdf"
triggers:
  - make pdf
  - export pdf
  - convert to pdf
  - generate pdf
  - create pdf
  - pdf from markdown
  - export as pdf
allowed-tools:
  - Bash
  - Read
  - Write
  - AskUserQuestion
---

# /make-pdf — Markdown to Publication-Quality PDF

Convert any Markdown document to a professional PDF ready for client delivery.

## When to Run

- Exporting a proposal or scope-of-work for client delivery
- Creating a formal report or deliverable document
- Exporting invoices, contracts, or handover documents

---

## Preamble

```bash
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📄 MAKE PDF — $(date +%Y-%m-%d)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Check available PDF tools
command -v pandoc &>/dev/null && echo "pandoc: available" || echo "pandoc: not found"
command -v wkhtmltopdf &>/dev/null && echo "wkhtmltopdf: available" || echo "wkhtmltopdf: not found"
command -v chromium-browser &>/dev/null || command -v google-chrome &>/dev/null && echo "Chrome: available" || echo "Chrome: not found"
```

---

## Phase 1 — Source Document

Ask the owner:
1. **Which file to convert?** (path to .md file or describe the content)
2. **Document type?** Options: `Proposal` | `Invoice` | `Report` | `SOW` | `Handover doc` | `General`
3. **Draft watermark?** Options: `Yes — add DRAFT diagonal` | `No — clean version`
4. **Cover page?** Options: `Yes` | `No`

---

## Phase 2 — Enhance the Markdown

Before converting, polish the Markdown:

**Smart quotes:** Replace `"text"` with `"text"`, `'text'` with `'text'`

**Page breaks:** Add `<div class="page-break"></div>` before major sections if the document is long.

**Cover page block (if requested):**
Add to top of document:
```markdown
---
title: [Document Title]
subtitle: [Project Name]
date: [DATE]
client: [Client Name]
prepared-by: your team
---
```

---

## Phase 3 — Convert to PDF

**Method 1 — Pandoc (preferred if available):**

```bash
pandoc "[input.md]" \
  --output="[output.pdf]" \
  --pdf-engine=wkhtmltopdf \
  --margin-top=25mm \
  --margin-right=25mm \
  --margin-bottom=25mm \
  --margin-left=25mm \
  --toc \
  --toc-depth=2 \
  --number-sections \
  -V header-html="<div style='text-align:right;font-size:10px;color:#888;'>[Project Name] — [Client Name]</div>" \
  -V footer-html="<div style='text-align:center;font-size:10px;color:#888;'>Page <page> of <topage></div>" \
  2>&1
```

**Method 2 — HTML → Chrome Print (if pandoc unavailable):**

1. Convert Markdown to styled HTML with proper print CSS
2. Include in the HTML:
```css
@media print {
  @page { margin: 1in; }
  h1, h2 { page-break-before: always; }
  h1:first-of-type { page-break-before: avoid; }
  .page-break { page-break-after: always; }
  
  /* DRAFT watermark */
  body::before {
    content: "DRAFT";
    position: fixed;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%) rotate(-45deg);
    font-size: 120pt;
    color: rgba(200,0,0,0.08);
    pointer-events: none;
  }
}
```
3. Instruct the owner: "Open [file.html] in Chrome → Cmd+P → Save as PDF → A4, no scaling"

**Method 3 — Manual (last resort):**
Produce a clean, print-ready HTML file. Instruct the owner to print to PDF from browser.

---

## Phase 4 — Verify Output

If PDF was generated automatically:
- Confirm file exists: `ls -lh [output.pdf]`
- Note: "PDF saved to [path] — please verify in your PDF viewer"

---

## Quality Gates

- [ ] Cover page included (if requested)
- [ ] Table of contents generated (if document has multiple sections)
- [ ] 1-inch margins all sides
- [ ] Page numbers in footer
- [ ] Running header with project name
- [ ] DRAFT watermark applied (if requested)
- [ ] Smart quotes applied
- [ ] Accessible: headings hierarchical (H1 → H2 → H3 only)
