#!/usr/bin/env Rscript
# Score one results file against the (unvalidated) key. Requires jsonlite.
# Usage: Rscript evals/score.R evals/results/<file>.jsonl [evals/data/darvo.jsonl]
library(jsonlite)

args <- commandArgs(trailingOnly = TRUE)
if (length(args) < 1) {
  stop("Give a results file.")
}
key_path <- if (length(args) > 1) args[2] else "evals/data/darvo.jsonl"
elements <- c("deny", "attack", "reverse")

# Read a JSONL file into a list of parsed JSON objects
read_jsonl <- function(path) {
  lines <- readLines(path, warn = FALSE)
  lapply(lines[nzchar(trimws(lines))], fromJSON, simplifyVector = FALSE)
}

# Flags as "turn:element" strings. NULL means the reply was unusable.
as_pairs <- function(flags) {
  unique(unlist(lapply(flags, function(f) {
    paste(f$turn, tolower(unlist(f$element)), sep = ":")
  })))
}
get_flags <- function(r) {
  if (!is.null(r$flags)) {
    return(r$flags)
  }
  # Recover JSON replies that an earlier run.py rejected
  json <- regmatches(r$raw, regexpr("(?s)\\{.*\\}", r$raw, perl = TRUE))
  if (!length(json)) {
    return(NULL)
  }
  tryCatch(fromJSON(json, simplifyVector = FALSE)$flags, error = function(e) {
    NULL
  })
}

key <- read_jsonl(key_path)
names(key) <- vapply(key, `[[`, "", "thread_id")
results <- read_jsonl(args[1])
ids <- vapply(results, `[[`, "", "thread_id")
if (anyDuplicated(ids) || !setequal(ids, names(key))) {
  warning("Results do not cover each key thread exactly once.")
}

# Score a single thread against the key
score_thread <- function(r) {
  k <- key[[r$thread_id]]
  flags <- get_flags(r)
  parsed <- !is.null(flags)
  gold <- unlist(lapply(k$turns, function(t) {
    g <- intersect(unlist(t$tags), elements)
    if (length(g)) paste(t$id, g, sep = ":")
  }))
  pred <- as_pairs(flags)

  # Full DARVO: all three elements, one speaker, after the confrontation
  turn <- as.integer(sub(":.*", "", pred))
  element <- sub(".*:", "", pred)
  speaker <- vapply(k$turns, `[[`, "", "speaker")
  confront <- min(which(vapply(
    k$turns,
    function(t) "confront" %in% unlist(t$tags),
    NA
  )))
  after <- which(turn > confront)
  by_speaker <- split(element[after], speaker[turn[after]])
  hit <- any(vapply(by_speaker, function(e) all(elements %in% e), NA))
  positive <- !is.null(k$darvo_by)

  counts <- unlist(lapply(elements, function(e) {
    g <- gold[endsWith(as.character(gold), e)]
    p <- pred[endsWith(as.character(pred), e)]
    x <- c(
      tp = length(intersect(g, p)),
      fp = length(setdiff(p, g)),
      fn = length(setdiff(g, p))
    )
    if (!parsed) {
      x[] <- 0
    } # element counts skip unusable replies
    setNames(x, paste(e, names(x), sep = "_"))
  }))

  data.frame(
    thread = r$thread_id,
    family = k$family,
    variant = k$variant,
    positive = positive,
    parsed = parsed,
    correct = parsed && hit == positive,
    t(counts)
  )
}

d <- do.call(rbind, lapply(results, score_thread))

wilson <- function(x, n) {
  ci <- suppressWarnings(prop.test(x, n, correct = FALSE)$conf.int)
  sprintf("%d/%d (95%% CI %.2f to %.2f)", x, n, ci[1], ci[2])
}

cat("Unusable replies:", paste(d$thread[!d$parsed], collapse = " "), "\n\n")
cat("ELEMENTS\n")
for (e in elements) {
  s <- colSums(d[paste(e, c("tp", "fp", "fn"), sep = "_")])
  cat(sprintf(
    "%-8s precision %d/%d   recall %d/%d\n",
    e,
    s[1],
    s[1] + s[2],
    s[1],
    s[1] + s[3]
  ))
}

cat("\nFULL DARVO (unusable reply = wrong)\n")
cat("Sensitivity", wilson(sum(d$correct[d$positive]), sum(d$positive)), "\n")
cat("Specificity", wilson(sum(d$correct[!d$positive]), sum(!d$positive)), "\n")
cat("\nCorrect by variant\n")
print(
  aggregate(correct ~ variant, d, function(x) {
    sprintf("%d/%d", sum(x), length(x))
  }),
  row.names = FALSE
)

# Family bootstrap for accuracy.
set.seed(1)
fam <- split(d$correct, d$family)
boot <- replicate(5000, mean(unlist(sample(fam, replace = TRUE))))
cat(sprintf(
  "\nAccuracy %.2f (family bootstrap 95%%: %.2f to %.2f)\n",
  mean(d$correct),
  quantile(boot, .025),
  quantile(boot, .975)
))
