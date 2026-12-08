# Well-posedness of the two-dimensional Hughes pedestrian model

Global existence, uniqueness, and stability for the two-dimensional Hughes pedestrian model remain largely open because the coupled eikonal gradient $\nabla_x \phi / \|\nabla_x \phi\|_2$ develops jump discontinuities along an evolving cut locus (turning ridge) that lacks BV regularity in general.

On a bounded 2D domain $\Omega \subset \mathbb{R}^2$ with exit $\Gamma_{\mathrm{exit}}$, the Hughes system couples the conservation law $\partial_t \rho - \operatorname{div}(\rho v(\rho) \nabla_x \phi / \|\nabla_x \phi\|_2) = 0$ to the eikonal equation $\|\nabla_x \phi\|_2 = c(\rho)$ with $\phi = 0$ on $\Gamma_{\mathrm{exit}}$. Unlike the 1D case, where the cut locus reduces to a single scalar point $\xi(t)$, in two dimensions the cut locus of the viscosity solution $\phi(\cdot, t)$ is a one-dimensional curved ridge whose geometry and normal velocity depend nonlocally and nonlinearly on $\rho(\cdot, t)$. Even for regularized elliptic–parabolic approximations, establishing uniform BV estimates and uniqueness in the vanishing-viscosity limit remains a central frontier problem in mathematical crowd dynamics (Di Francesco et al. 2011; Amadori–Goatin–Rosini 2014; Bellomo–Dogbe 2011).

## Depends on

- [Hughes macroscopic pedestrian flow model](hughes-macroscopic-pedestrian-flow-model.md)
- [Existence of weak entropy solutions for the one-dimensional Hughes model](one-dimensional-hughes-riemann-and-wave-front-existence.md)
- [Comparison principle for first-order equations](../../viscosity-solutions-of-hamilton-jacobi-equations/comparison-principle-structure-conditions.md)

## Proof depends on

- [Hughes macroscopic pedestrian flow model](hughes-macroscopic-pedestrian-flow-model.md)
- [Existence of weak entropy solutions for the one-dimensional Hughes model](one-dimensional-hughes-riemann-and-wave-front-existence.md)
- [Comparison principle for first-order equations](../../viscosity-solutions-of-hamilton-jacobi-equations/comparison-principle-structure-conditions.md)

## Expansion

A full expansion should decompose this frontier node into: (1) existence of classical/weak solutions for the doubly regularized parabolic–elliptic Hughes system ($\delta \Delta \rho$ and $\varepsilon \Delta \phi$); (2) semiconcavity and stability estimates for the 2D eikonal equation with $L^\infty$ or BV right-hand side $c(\rho)$; (3) characterization of non-classical entropy conditions across a moving 2D cut-locus hypersurface; and (4) uniqueness or counterexamples to $L^1$ stability in 2D domains with multiple exits and obstacles.

## Sources

- [R. L. Hughes, A continuum theory for the flow of pedestrians, *Transp. Res. Part B* 36 (2002), 507–535](https://doi.org/10.1016/S0191-2615(01)00015-7), Sections 2–3.
- [M. Di Francesco, P. A. Markowich, J.-F. Pietschmann, and M.-T. Wolfram, On the Hughes' model for pedestrian flow: the one-dimensional case, *J. Differential Equations* 250 (2011), 1334–1362](https://doi.org/10.1016/j.jde.2010.10.015), Section 1 and Remark 1.1.
- [D. Amadori, P. Goatin, and M. D. Rosini, Existence results for Hughes' model for pedestrian flows, *J. Math. Anal. Appl.* 420 (2014), 387–406](https://doi.org/10.1016/j.jmaa.2014.05.072), Section 1.
- [N. Bellomo and C. Dogbe, On the modeling of traffic and crowds: a survey of models, speculations, and perspectives, *SIAM Rev.* 53 (2011), 409–463](https://doi.org/10.1137/090746677), Section 4.
