# Forward-assignment postcondition formula

The formula
`∃z. P[z/x] ∧ x = e[z/x]`: in both `P` and `e`, `[z/x]` renames the free
variable `x` to `z` via `Function.update id x z` and `rename` / `renameTerm`,
avoiding capture (bound variables are unchanged). The free `x` in the equality
is the final value; the bound variable (written `z`) ranges over the domain and
stands for the old value. Binding is via `BoundedFormula.relabel` and `.ex`.
