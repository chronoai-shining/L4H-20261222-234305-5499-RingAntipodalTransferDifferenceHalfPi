# Difference of the probability transfers through two antipodal points on a ring at alpha equal to pi over 2

## Original statement

For every $N\ge0$, all $c_{-N},\dots,c_N\in\mathbb C$ with $\sum_{m=-N}^{N}|c_m|^2=1$ and every angle $\varphi$, $T_{QM}(\varphi,\pi/2)-T_{QM}(\varphi+\pi,\pi/2)=1-2\int_{\varphi}^{\varphi+\pi}|\psi_0(\theta)|^2\,d\theta$, where $\psi_0(\theta)=\frac{1}{\sqrt{2\pi}}\sum_{m=-N}^{N}c_m e^{i(m\theta+m^2\pi/2)}$ is the wave function at the initial time $-T/2$.

## Source or original work

Shiloh Kiu, Tomasz Paterek and Arseni Goussev, arXiv 2612.00327 version 1, Section V, Eq. (45), proved in Appendix B.

## Definitions and assumptions

Here $T_{QM}(\varphi,\pi/2)=\frac12\sum_{m,n=-N}^{N}(m+n)\,\overline{c_m}\,c_n\,\operatorname{sinc}\big(\tfrac{\pi}{2}(m^2-n^2)\big)e^{-i(m-n)\varphi}$ with $\operatorname{sinc}0=1$ is the transfer of Eq. (17) at $\alpha=\pi/2$. By Eq. (14) with time measured through $\alpha$, the wave function at time $-T/2$ is $\psi_0$, and $P=\int_{\varphi}^{\varphi+\pi}|\psi_0(\theta)|^2\,d\theta$ is its probability on the semicircle from $\varphi$ to $\varphi+\pi$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section V, Analytical upper bound for alpha equal to pi over 2

https://arxiv.org/pdf/2612.00327v1

Paper 6b2a1d95c055d8e48efa9926 / 3 / s5

SHA-256: d05cb43b987f6ec4118fc39b4f5fd1cffef8db06c9fb5d0ddc40bd4ac39bb332

Page 9, Section V, second paragraph, Eq. (45), difference of the transfers through two antipodal points

$T_{QM}(\varphi,\pi/2)-T_{QM}(\varphi+\pi,\pi/2)=1-2P$, where $P\ge0$ is the initial probability of finding the particle in the semicircle between $\varphi$ and $\varphi+\pi$
