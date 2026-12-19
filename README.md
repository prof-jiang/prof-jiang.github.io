# prof-jiang.github.io
Home page

## Local articles

Open [_site/index.html](_site/index.html) after building. The index and each article are HTML files with embedded styles and scripts. Keep their relative paths together. MathJax for future equations can require internet access.

Run `./render-local.ps1` in PowerShell from this directory with Quarto installed (tested with 1.11.9). It renders in a temporary directory to avoid Dropbox file locks and copies the HTML back. Remove the corresponding generated HTML after deleting or renaming a source. Outside a synced folder, `quarto preview` also provides live reload.

Edit `articles/attention_notes.qmd` directly. Add one QMD file per new article in `articles/` with title, description, optional date and categories in YAML. Use # for sections and ## for subsections. Keep drafts elsewhere. The index lists articles automatically, newest dated items first. Run `./render-local.ps1 -PublishCopy` to also refresh the GitHub Pages copies at `index.html` and `articles/*.html` before committing. This command does not push to GitHub.

`_quarto.yml` selects the theme, navigation and grid. `assets/styles.css` sets typography, responsive contents, focus, reduced motion and space below the final heading. `articles/_metadata.yml` applies the left outline and margin notes only to articles. Native anchor navigation with CSS smooth scrolling preserves fragment history. `assets/reader.html` follows Quarto's active class, includes the title area in the first section, keeps the active link visible, and adds disclosure buttons and a mobile toggle to the same outline.

