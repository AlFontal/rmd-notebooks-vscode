# Run from the repository root with Rscript --vanilla scripts/smoke_plot_capture.R
session <- file.path("media", "r", "rmd_notebooks_session.R")
r_bin <- file.path(R.home("bin"), "R")

check_chunk <- function(code, expected) {
  artifacts <- tempfile("plots-")
  on.exit(unlink(artifacts, recursive = TRUE, force = TRUE), add = TRUE)
  input <- c(
    "RMD_NOTEBOOKS_COMMAND_V2", "WORKDIR:",
    paste0("ARTIFACT_DIR:", utils::URLencode(artifacts, reserved = TRUE, repeated = TRUE)),
    "PLOT_WIDTH:", "PLOT_HEIGHT:", "PLOT_DPI:",
    "DF_RENDER:1", "DF_MAX_ROWS:50", "DF_MAX_COLUMNS:50",
    "CODE_COUNT:1", paste0("LINE:", utils::URLencode(code, reserved = TRUE, repeated = TRUE)),
    "RMD_NOTEBOOKS_END"
  )
  output <- system2(r_bin, c("--vanilla", "--slave"), stdout = TRUE,
                    input = c(sprintf("source('%s')", session), input))
  status <- attr(output, "status")
  stopifnot(is.null(status) || status == 0L, "SUCCESS:1" %in% output)
  start <- grep("^SECTION:EVENT_TYPES:COUNT:", output)
  end <- grep("^SECTION:EVENT_VALUES:COUNT:", output)
  stopifnot(length(start) == 1L, length(end) == 1L)
  types <- sub("^LINE:", "", output[seq_along(output) > start & seq_along(output) < end])
  if (!identical(types, expected)) {
    stop(sprintf("%s produced events [%s], expected [%s]", code, toString(types), toString(expected)))
  }
  stopifnot(length(list.files(artifacts, pattern = "[.]png$")) == sum(expected == "PLOT"))
}

check_chunk("x <- 42", character())
check_chunk("print(42)", "STDOUT")
check_chunk("plot(1); print(42); plot(2)", c("PLOT", "STDOUT", "PLOT"))
check_chunk("grid::grid.draw(grid::rectGrob())", "PLOT")
message("Plot capture checks passed.")
