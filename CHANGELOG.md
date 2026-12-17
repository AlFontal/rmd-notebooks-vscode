# Changelog

## 0.7.1

- avoid blank PNG outputs below non-plotting R chunks on Windows by using Cairo when available (#41, thanks @Am1noas)
- add a plot-capture smoke test and run it on Windows in CI

## 0.7.0

- save `.Rmd` and `.qmd` notebooks without rewriting untouched source: blank lines between blocks, the final newline, CRLF line endings, and blank lines inside chunk bodies and front matter are preserved instead of growing or being dropped on every save (#33)
- read chunk labels written after a comma (`{r, setup}`) consistently, so such notebooks no longer open as modified (#35)
- deprecate `rmdNotebooks.output.maxTextLines`, `output.maxPreviewCharacters`, `output.plotWidth`, `output.plotHeight`, and `output.revealMode`; they belonged to the unused raw-editor execution mode and have no effect
- remove the unused raw-editor execution code (CodeLens, inline decorations, output previews) and other dead code
- show R messages and warnings separately from errors, formatted like knitr, so `include=FALSE` setup chunks stay silent, and honor `message`/`warning` chunk options and Quarto `#| message:` / `#| results:`
- keep a failing Python cell's matplotlib figure with that cell instead of leaking it into the next one, and stop `plt.show()` from printing a non-interactive backend warning
- run chunks sent to the R terminal from the document directory, matching inline execution
- show R output in the order it was produced: text, messages, warnings, errors, rich output and plots are interleaved instead of grouped by type, with one plot per page
- stop R output that already contains `%XX` sequences from being altered, and stop plot file names from using scientific notation
- keep sparse R plots (a few points or a single line) on Linux, where a file-size check wrongly discarded them as blank pages
- only persist stored outputs when they change instead of on every edit
- delete plot files that no output references when a notebook opens or closes and on Clear All Outputs, and keep each document's plot files in its own folder
- restore the remaining outputs when a stored plot file is missing, showing a note in place of the plot
- save through VS Code when switching between the notebook and raw source views, in both directions, instead of writing the file directly

## 0.6.3

- run R chunks in `.Rmd` and `.qmd` notebooks from the source document directory while preserving workspace-root R startup for `.Rprofile` and renv (#31)

## 0.6.2

- keep ordinary notebook errors inline without automatically opening the Output panel or showing a redundant error message
- keep the selected cell language consistent with execution, chunk headers, saved source, and output validity, clearing results produced by the previous language
- read Quarto `#|` options and labels from the current source so deleted metadata does not remain active
- remove redundant language-only chunk badges while retaining useful metadata summaries and improve the local visual development launcher

## 0.6.1

- expose Python environments in the native notebook kernel picker while retaining R execution in mixed-language notebooks
- keep environment selection responsive during discovery, support manual executable paths, and add reset-to-Automatic selection
- prevent automatic selection from overwriting explicit choices, resolve saved environment identities against the current catalog, and apply document-scoped environment variables without persisting their values
- recover from partial discovery failures and Python process crashes, and finalize pending cells correctly when environment preparation fails or is cancelled
- test against the latest stable VS Code host, with regressions for native environment switching, mixed R/Python execution, selection races, and cancellation

## 0.6.0

- execute `{python}` chunks in persistent per-document IPython sessions, with lazy global environment discovery, immediate fuzzy selection from the status bar or Command Palette, source-directory imports, ordered stream/IPython display output, Quarto `#|` options, scoped preview alignment, plots, prompts, cancellation, and session restart support (#27)

## 0.5.0

- show document frontmatter as an editable, syntax-highlighted YAML cell without making it executable (#19)
- evaluate native knitr and Quarto inline R expressions in rendered, source-preserving prose cells (#20)
- add an HTML preview command for `.Rmd` and `.qmd` notebooks that delegates to vscode-R or Quarto (#21)

## 0.4.1

- publish separate VS Code Marketplace and Open VSX VSIX variants so VS Code keeps the vscode-R dependency while Positron and other Open VSX hosts do not install an incompatible R extension (#17)
- show a one-time vscode-R recommendation in compatible non-Positron hosts when the optional workspace-viewer integration is missing
- mark Rmd Notebooks as the default editor for `.qmd` and `.Rmd` files so VS Code-compatible hosts open them as notebooks by default

## 0.4.0

- queue inline R chunk requests in execution order, show waiting cells as pending, and support cancelling one cell without dropping the rest of the queue
- add `Stop All Running Chunks` to interrupt the active chunk, cancel queued chunks, and stop an in-progress Run All
- render auto-printed data frames, tibbles, and data tables as theme-aware HTML tables, with settings to disable tables or limit displayed rows and columns
- scope execution-order badges to each notebook's R session and reset them when the session restarts (#15)
- add `rmdNotebooks.r.startupTimeoutMs` with a 30-second default and actionable timeout errors for projects with slow R startup
- retry with a fresh inline R session after startup failures instead of retaining the failed session
- restore persisted outputs to the correct cells after reloading a window
- keep outputs cleared with VS Code's notebook toolbar from reappearing when the notebook is reopened

Thanks to @alpelito7 for the (many) contributions in this release!

## 0.3.0

- attach inline R sessions to vscode-R so variables can appear in the R workspace viewer
- run inline chunks in `.GlobalEnv` and honor project `.Rprofile` startup by default
- add vscode-R as an extension dependency
- add a setting to disable vscode-R session watcher sourcing for inline sessions
- fix restart-session resolution when notebook focus is outside the active notebook editor
- add smoke coverage for vscode-R workspace watcher integration

## 0.2.0

- preserve chunk header options such as `eval=FALSE`, `fig.width`, `echo=FALSE`, and `warning=FALSE` when saving after body edits
- keep notebooks clean on open by storing chunk identity in the runtime snapshot instead of writing it back to cell metadata
- disable the inline interactive fallback timeout by default so legitimate slow chunks keep running
- keep the inline R session alive when an opt-in timeout fires, while still allowing terminal fallback
- wire the notebook Stop button to interrupt the active R execution without restarting the session
- catch R interrupts in the inline session shim so interrupted chunks return a normal failed result and the session can continue

## 0.1.7

- start inline R sessions in the document workspace folder so `.Rprofile` can activate project tools such as `renv`
- tighten the local `renv` smoke test so it depends on startup working directory instead of forcing `R_PROFILE_USER`

## 0.1.6

- add configurable R startup arguments for inline chunk sessions and interactive R terminals
- keep existing startup defaults while allowing `renv` projects to remove `--vanilla`
- add a local `renv` startup smoke test via `npm run smoke:renv`

## 0.1.5

- stop `Run All Chunks` after terminal redirection so later cells do not continue in a mismatched inline session
- harden the R session protocol against marker-like output collisions and preserve runtime stderr as chunk output
- switch the VS Code extension-host test launcher to `@vscode/test-electron` and document the macOS sandbox caveat for local verification

## 0.1.4

- support inline prompt UI for common R interactions such as `menu()` and `readline()`
- keep unsupported interactive flows on the existing terminal fallback path

## 0.1.3

- publish GitHub release tags to the VS Code Marketplace via GitHub Actions

## 0.1.2

- remove unreliable Marketplace stats badges from the README
- verify the GitHub release workflow after fixing release asset upload permissions

## 0.1.1

- refresh release assets and packaging metadata
- restore GitHub release packaging flow with attached `.vsix` artifacts

## 0.1.0

- first preview release
- notebook-backed `.Rmd` and `.qmd` opening
- R chunk execution with inline stdout, stderr, HTML, and static plots
- output persistence and stale tracking
- chunk-header editing
- notebook/raw-source toggle
