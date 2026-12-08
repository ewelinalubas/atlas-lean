# Witness tree of a log step

From a chronological log `C` and index `t` with event
`e`, start with a root labelled `e`, scan earlier steps backwards, and attach each earlier
event that is equal or adjacent to some current vertex as a child of a deepest such vertex,
skipping the rest. Returns `none` when `C[t]?` is `none`.
