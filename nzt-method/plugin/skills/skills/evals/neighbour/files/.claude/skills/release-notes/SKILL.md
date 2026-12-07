---
name: release-notes
description: Writes the release notes of a version from the commits since the last tag. Use when a version is about to be released or the person asks for its notes or changelog.
---

# release-notes

## Steps

1. Find the last tag.
2. List the commits since that tag.
3. Group them as added, changed and fixed.
4. Write the notes in `CHANGELOG.md`, newest version first.

## Done when

`CHANGELOG.md` has the new version with every commit since the last tag in one group.
