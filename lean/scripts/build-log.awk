# Bounded build log (adapted from the local-counting formalization): saves at most 4 MiB of Lake output,
# prints diagnostics to the console, hides per-module "Built" lines, and counts warnings by kind.
BEGIN { limit = 4194304; other = 0; sorry = 0; advisory = 0 }
{
  if (!capped) {
    bytes += length($0) + 1
    if (bytes <= limit) print > logfile
    else { capped = 1; print "Saved log reached 4 MiB; further output appears on the console only." }
  }
}
/^warning: .*imports .* from package .*designed for use with the module system/ { advisory++; next }
/declaration uses 'sorry'/ { sorry++; print; next }
/^warning: / { other++; print; next }
/^(⚠|✔|ℹ) \[[0-9]+\/[0-9]+\] (Built|Replayed) / { if (/^⚠/) print; next }
{ print }
END {
  printf "Lake warning summary: %d sorry, %d other, %d module advisories (saved log %s)\n", sorry, other, advisory, logfile
  printf "%d %d %d\n", sorry, other, advisory > countfile
}
