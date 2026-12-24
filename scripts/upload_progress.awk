# Turns curl's progress meter (one \r-terminated line a second) into a log
# line every 5 s: uploaded / total, percent, current and average speed, ETA.
# Anything that isn't a meter line (curl's error messages) passes through.
function human(s) { return s ~ /[0-9]$/ ? s "B" : toupper(s) "B" }
NF == 12 && $1 ~ /^[0-9]+$/ && $10 ~ /^[0-9]+:/ {
  if ($5 >= 100) {
    if (!done) { print "upload   " human($6) " / " human($2) " (100%) · avg " human($8) "/s · took " $10; done = 1 }
    else if (++waited % 15 == 0) print "waiting for the backend's answer… (" $10 " elapsed)"
  } else if (n++ % 5 == 0) {
    print "upload   " human($6) " / " human($2) " (" $5 "%) · now " human($12) "/s · avg " human($8) "/s · elapsed " $10 " · left " $11
  }
  fflush(); next
}
/% Total|Dload/ || NF == 0 { next }
{ print; fflush() }
