# Has Sample At Depth

Detect a sample within a generation cutoff, starting with vertex `a` at time `t` before
the present. Its lifetime is exponential with rate `birthRate + μ + ψ`; its first event is birth,
death or sampling with probabilities proportional to `birthRate`, `μ` and `ψ`. Birth creates two
independent daughters. A lineage reaching the present is sampled with probability `ρ`.
Unresolved vertices at cutoff zero contain no detected sample. Stopping at the first sample
on a branch preserves the event that at least one sample exists, regardless of removal.
Logarithms and division are totalized on null endpoint noise and outside admissible parameters.
