# Oosawa–Asakura nucleated polymerization moment ODEs

The Oosawa–Asakura model describes homogeneous nucleated linear polymerization of monomers into filaments via a closed two-variable ODE system for filament number concentration $P(t)$ and polymerized mass concentration $M(t)$ under monomer conservation.

**Definition.** Fix critical nucleus size $n_c \in \mathbb{N}$ with $n_c \ge 2$, primary nucleation rate constant $k_n > 0$, bidirectional elongation rate constant $k_+ > 0$, and total monomer mass concentration $m_{\mathrm{tot}} > 0$. Let $P \colon [0, \infty) \to [0, \infty)$ denote the filament number concentration and $M \colon [0, \infty) \to [0, m_{\mathrm{tot}}]$ denote the polymerized monomer mass concentration, with free monomer concentration

$$
m(t) = m_{\mathrm{tot}} - M(t) \in [0, m_{\mathrm{tot}}].
$$

In the elongation-dominated irreversible limit (neglecting depolymerization, fragmentation, secondary nucleation, and the direct nucleus-mass contribution $n_c k_n m^{n_c}$ relative to $2 k_+ m P$), the **Oosawa–Asakura nucleated polymerization ODEs** are

$$
\frac{dP}{dt} = k_n\, m(t)^{n_c},
$$

$$
\frac{dM}{dt} = 2 k_+\, m(t)\, P(t),
$$

equivalently $\frac{dm}{dt} = -2 k_+ m(t) P(t)$, with initial data $P(0) = P_0 \ge 0$ and $M(0) = M_0 \in [0, m_{\mathrm{tot}})$ (so that initial free monomer concentration satisfies $m_0 = m_{\mathrm{tot}} - M_0 > 0$).

## Depends on

- [Moment equations for nucleated polymerization with secondary pathways](../../biochemistry/molecular-biophysics/aggregation-kinetics/moment-equations-for-nucleated-polymerization-with-secondary-pathways.md)

## Proof depends on

None.

## Sources

- F. Oosawa and S. Asakura, *Thermodynamics of the Polymerization of Protein* (Academic Press, 1975), Chapter 4, [ISBN 978-0-12-527050-2](https://www.sciencedirect.com/book/9780125270502/thermodynamics-of-the-polymerization-of-protein).
- F. Oosawa and M. Kasai, "A theory of linear and helical aggregations of macromolecules", *Journal of Molecular Biology* 4 (1962), 10–21, Section 4, [doi:10.1016/S0022-2836(62)80112-0](https://doi.org/10.1016/S0022-2836(62)80112-0).
- T. P. J. Knowles, C. A. Waudby, G. L. Devlin, S. I. A. Cohen, A. Aguzzi, M. Vendruscolo, E. M. Terentjev, M. E. Welland, and C. M. Dobson, "An analytical solution to the kinetics of breakable filament assembly", *Science* 326 (2009), 1533–1537, [doi:10.1126/science.1178250](https://doi.org/10.1126/science.1178250).
