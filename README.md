# corewing-desktop-build

Build runner for the CoreWing desktop edition. This repository contains no
application source: the workflow checks the source out of a private repository
with a read-only deploy key and builds it on GitHub-hosted runners.

Build output is uploaded as a password-protected archive.
