#!/usr/bin/env nu

def --wrapped gitt [...args] { git -C ~/projects/pweb ...$args }

gitt fetch
gitt branch --all --contains (gitt rev-parse origin/main)
print "~1"
gitt branch --all --contains (gitt rev-parse origin/main~1)

