# Robust tube-MPC for Clohessy–Wiltshire proximity operations under bounded disturbances

Applying Mayne–Seron–Raković tube MPC to the discrete-time disturbed Clohessy–Wiltshire plant with Pontryagin-tightened docking-corridor, velocity, and thrust limits and a tightened passively safe terminal set guarantees recursive feasibility, hard corridor safety, and robust convergence under all bounded thruster disturbances.

Consider the discrete-time disturbed Clohessy–Wiltshire proximity-operations plant $X_{k+1} = A_d X_k + B_d u_k + w_k$ ($w_k \in W$ compact convex containing $0$, $n\Delta t \notin \pi\mathbb{Z}_{>0}$) subject to closed convex state constraints $\mathbb{X} \subset \mathbb{R}^6$ (encoding the line-of-sight docking corridor cone, relative speed bound, and active linearized collision-avoidance half-spaces) and compact convex thruster limits $\mathbb{U} \subset \mathbb{R}^3$ containing $0$.

Fix a Schur-stabilizing ancillary feedback gain $K \in \mathbb{R}^{3 \times 6}$ ($\rho(A_d + B_d K) < 1$) and a compact convex robust positively invariant (RPI) error tube $Z \subset \mathbb{R}^6$ obeying $(A_d + B_d K)Z \oplus W \subseteq Z$ with $Z \subset \operatorname{int}(\mathbb{X})$ and $K Z \subset \operatorname{int}(\mathbb{U})$. Define the tightened nominal constraints $\bar{\mathbb{X}} = \mathbb{X} \ominus Z$ and $\bar{\mathbb{U}} = \mathbb{U} \ominus K Z$, and choose a closed convex nominal terminal set $\bar{\mathbb{X}}_f \subseteq \bar{\mathbb{X}}$ invariant under terminal feedback $\kappa_f(\bar X) \in \bar{\mathbb{U}}$ such that every state in $\bar{\mathbb{X}}_f \oplus Z$ satisfies the $M$-step robust passive-abort clearance against the target keep-out zone $\mathcal{K}$. For horizon $N \ge 1$, let $\bar{\mathbb{X}}_N \subseteq \bar{\mathbb{X}}$ denote the set of nominal initial states $\bar X_0$ admitting a feasible nominal input sequence $(\bar u_0, \dots, \bar u_{N-1})$ with $\bar X_i \in \bar{\mathbb{X}}$, $\bar u_i \in \bar{\mathbb{U}}$, and $\bar X_N \in \bar{\mathbb{X}}_f$.

**Theorem (Robust tube-MPC for spacecraft proximity operations).** At every step $k \ge 0$, solve the finite-horizon nominal quadratic/SOCP program minimizing $\sum_{i=0}^{N-1}(\bar X_i^\top Q \bar X_i + \bar u_i^\top R \bar u_i) + \bar X_N^\top P \bar X_N$ ($Q, R, P \succ 0$ with $P$ satisfying the discrete Lyapunov inequality under $\kappa_f$) over $(\bar X_0, \bar{\mathbf{u}})$ subject to $X_k \in \bar X_0 \oplus Z$, $\bar X_i \in \bar{\mathbb{X}}$, $\bar u_i \in \bar{\mathbb{U}}$, and $\bar X_N \in \bar{\mathbb{X}}_f$, and apply $u_k = \bar u_0^\star + K(X_k - \bar X_0^\star)$. Then for every initial state $X_0 \in \bar{\mathbb{X}}_N \oplus Z$ and every disturbance sequence $(w_k)_{k \ge 0}$ in $W$:
1. **Recursive feasibility and hard proximity constraints.** The optimization problem remains feasible for all $k \ge 0$, and the closed-loop spacecraft state and thruster commands satisfy $X_k \in \mathbb{X}$ and $u_k \in \mathbb{U}$ for all $k \ge 0$.
2. **Robust exponential convergence to the RPI tube $Z$.** The closed-loop trajectory converges exponentially to the RPI neighborhood $Z$ around the target docking state.
3. **Contingency reachability of the passively safe terminal set.** At every step $k \ge 0$, because $\bar X_{N|k}^\star \in \bar{\mathbb{X}}_f$ and $X_k \in \bar X_{0|k}^\star \oplus Z$, committing at step $k$ to the planned nominal sequence $(\bar u_{0|k}^\star, \dots, \bar u_{N-1|k}^\star)$ under the ancillary feedback $K$ (without re-optimizing) drives the disturbed spacecraft state into $\bar{\mathbb{X}}_f \oplus Z$ at step $k + N$ under every disturbance realization, guaranteeing an executable contingency path to a passively safe abort state at every epoch.

## Expansion

Decomposing this specialization into ready lemmas (reusing the general linear tube-MPC infrastructure) requires:

1. **RPI tube outer approximation for 6D CW error dynamics.** Compute a finite-step polytopic or ellipsoidal RPI outer approximation $Z \supseteq Z_\infty = \bigoplus_{i=0}^\infty (A_d + B_d K)^i W$ (Raković et al. 2005) and verify the explicit Pontryagin-difference tightening of the Lorentz docking-corridor cone $\mathcal{C}_{\mathrm{LoS}} \ominus \pi_r(Z)$ and thruster ball $\mathbb{U} \ominus K Z$.
2. **Passively safe terminal invariant set construction.** Prove that a tightened neighborhood of a v-bar holding point or a discrete-time bounded CW safety ellipse ($c = 0$) satisfies $(A_d + B_d \kappa_f)\bar{\mathbb{X}}_f \subseteq \bar{\mathbb{X}}_f$ and keeps all free-drift rollouts $\pi_r(A_d^j(\bar{\mathbb{X}}_f \oplus Z))$ outside the keep-out region $\mathcal{K}$ for $j = 0, \dots, M$ (with worst-case unforced disturbance propagation $\bigoplus_{i=0}^{j-1} A_d^i W$).
3. **Closed-loop recursive feasibility and exponential tube stability.** Combine the CW-specific tightened constraints and terminal set with the general Mayne–Seron–Raković tube-MPC theorem.

## Depends on

- [Robust positively invariant sets and error tubes for linear systems](../../robot-dynamics-and-control/robust-positively-invariant-sets-and-error-tubes.md)
- [Tube model predictive control: recursive feasibility and robust stability](../../robot-dynamics-and-control/tube-model-predictive-control-recursive-feasibility-and-robust-stability.md)
- [Existence of an optimal input sequence in finite-horizon control](../../../../Analysis/control-theory/finite-horizon-model-predictive-control/exists-optimal.md)
- [Discrete-time disturbed Clohessy–Wiltshire proximity-operations plant](discrete-time-disturbed-cw-proximity-operations-plant.md)
- [Passive safety and abort-invariant relative orbit sets for microgravity proximity operations](passive-safety-and-abort-invariant-relative-orbit-sets.md)

## Proof depends on

- [Robust positively invariant sets and error tubes for linear systems](../../robot-dynamics-and-control/robust-positively-invariant-sets-and-error-tubes.md)
- [Tube model predictive control: recursive feasibility and robust stability](../../robot-dynamics-and-control/tube-model-predictive-control-recursive-feasibility-and-robust-stability.md)
- [Discrete-time disturbed Clohessy–Wiltshire proximity-operations plant](discrete-time-disturbed-cw-proximity-operations-plant.md)
- [Passive safety and abort-invariant relative orbit sets for microgravity proximity operations](passive-safety-and-abort-invariant-relative-orbit-sets.md)

## Sources

- D. Q. Mayne, M. M. Seron, and S. V. Raković, *Robust model predictive control of constrained linear systems with bounded disturbances*, Automatica 41(2) (2005), 219–224, [doi:10.1016/j.automatica.2004.08.019](https://doi.org/10.1016/j.automatica.2004.08.019), Sections 2–3.
- M. Mammarella, E. Capello, H. Park, G. Guglieri, and M. Romano, *Tube-based robust model predictive control for spacecraft proximity operations in the presence of persistent disturbance*, Aerospace Science and Technology 77 (2018), 585–594, [doi:10.1016/j.ast.2018.04.009](https://doi.org/10.1016/j.ast.2018.04.009), Sections 3–4.
- A. Weiss, M. Baldwin, R. S. Erwin, and I. Kolmanovsky, *Model predictive control for spacecraft rendezvous and docking: strategies for handling constraints and case studies*, IEEE Transactions on Control Systems Technology 23(4) (2015), 1638–1647, [doi:10.1109/TCST.2014.2379639](https://doi.org/10.1109/TCST.2014.2379639), Section III.
