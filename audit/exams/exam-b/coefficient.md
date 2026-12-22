# Recomputed separation coefficient (written before reading T/13-separation.md §§13.4–13.6)

Sources read at this point: T/12-channels.md (all) and T/13-separation.md lines 1–56 (§§13.1–13.3) only.

## Reduction of (13.1) to four scalar equations

Notation. In channel $j$ write $x_j=D_j^2t_j^2\theta_j/J_j$, $w_j=\theta_jD_j^2/J_j$, $A_j=\mathbb Eg_j^2$, $\Delta_j=\theta_jt_j^2-A_j$, $y_j=D_j^2\Delta_j/J_j^2$.

**Step 1.** Stein's identity and the derivative equation give $\mathbb E[g_jZ]=t_j\theta_j$. Hence $\mathbb E(D_jg_j-X_j)^2=D_j^2(A_j-\theta_j^2t_j^2)$, and the variance equation becomes $\theta_jJ_jx_j=\sum_kT_{jk}(x_k-y_k)$.

**Step 2.** The column sums give $\sum_kT_{jk}=J_j\theta_j$. For $q=2$ the variance equations are therefore equivalent to

- (E3) $w_0\Delta_0+w_1\Delta_1=0$, which is §13.2's $\sum_j\mathbb E g_jk_j=0$;
- (E4) $2T_{01}(x_1-x_0)=(T_{00}-T_{01})y_0+(T_{01}-T_{11})y_1$.

**Step 3.** Both experiments have $v=0$: split has $K=0$, and mixed has a channel-symmetric solution. So $\theta_j=F_j(t_j)$ and $\Delta_j=G_j(t_j)$ are one-type functions of the scale alone, once the offset solving $g\perp E$ is inserted.

**Step 4.** Realizability. With $\det D=1$ and $\omega=D_0^4/(1+D_0^4)$, we have $J_0=b^2+2b(1-b)\omega$, $J_1=b^2+2b(1-b)(1-\omega)$ and $T_{01}=2b(1-b)\omega(1-\omega)$. Put $\bar\theta=(\theta_0+\theta_1)/2$, $\varepsilon=(\theta_0-\theta_1)/2$ and $P=\bar\theta(1-\bar\theta)$. Then exactly
$$b=1-\bar\theta,\qquad \omega=\tfrac12(1-\varepsilon/P),\qquad 2T_{01}=P-\varepsilon^2/P,$$
$$\frac{w_0}{w_1}=\frac{Q-\varepsilon^3}{Q+\varepsilon^3},\qquad Q=P^2-\varepsilon^2(1-P).$$
The bracket in (E4) equals $\Omega\,[2-2T_{01}(1/(\theta_0J_0)+1/(\theta_1J_1))]=6\varepsilon^2\Omega/P+O(\varepsilon^4)$, where $\Omega=w_0\Delta_0$ (this uses $(J-\theta)^2=1-4P$).

## Mixed and split

**Mixed.** $D=I$, the scale $t_P$ is common, $G_0(t_P)+G_1(t_P)=0$ and $b_P=1-\tfrac12\sum_jF_j(t_P)$. In the mixed case $F_j,G_j$ denote the two half-site one-row problems with masses $l_1=\alpha+\beta$ and $l_2=\alpha-\beta$.

**Split.** Channel $j$ is the one-row problem with mass $l_{j+1}$. Write $h=(l_1^2-l_2^2)/2=2\alpha\beta$.

1. At first order in $h$, the realizability equation forces $2\lambda=-(\text{antisymmetric }\theta)/P$, which gives $w_0=w_1$. Then (E4) gives $x_0=x_1$, so $t_0=t_1$.
2. By channel-swap oddness, $t_0-t_1=O(h^3)$ and $w_0/w_1-1=O(h^3)$.
3. The exact cubic defect in $w_0/w_1$ gives $\Delta_0+\Delta_1=2\varepsilon^3g_P/P^2+O(h^6)$, with $g_P=G_0(t_P)$.
4. (E4) gives $t_0-t_1=P^{-2}\left[\varepsilon^3\bar t-3\varepsilon^2g_P/\bar t\right]+O(h^5)$.

**Result.**
$$b_W-b_P=-\frac{\bar F'}{2\bar G'}(\Delta_0+\Delta_1)+\Big(\frac{\bar F'G_a'}{\bar G'}-F_a'\Big)\frac{t_0-t_1}{2}+O(h^6),$$
where the subscript $a$ denotes the half-difference between channels.

## One-row Gaussian quantities at $r=0$

At $r=0$ put $\tau=1/t_*$, $\psi=(1-\rho)\varphi_N(\tau)$, $\theta=(1-\rho)(2\Phi(\tau)-1)$ and $J=1-\theta=b_*$ (the Gaussian curve).

- From $u=l/J+O(l^3)$: $F'=-2\psi/t^2$ and $G'=2\psi$, so $F'/G'=-1/t^2$.
- $\varphi:=\partial_{l^2}F=-\psi/(J^2t^3)$.
- $\gamma:=\partial_{l^2}G=(tJ+\psi)/(tJ^2)$.
- Check: the one-row curvature is $b_1(l)=b_*-l^2/(Jt^2)+O(l^4)$.

**Cancellation.** $\varphi'+\gamma'/t^2=0$ identically in $t$. Using $J'=2\psi/t^2$ and $\psi'=\psi/t^3$:
- $\varphi'=-\psi/(t^6J^2)+4\psi^2/(t^5J^3)+3\psi/(t^4J^2)$;
- $\gamma'=\psi/(t^4J^2)-3\psi/(t^2J^2)-4\psi^2/(t^3J^3)$.

Hence the coefficient of $t_0-t_1$, namely $h(F'\gamma'/G'-\varphi')=-h(\gamma'/t^2+\varphi')$, vanishes. Only the cubic defect of $w_0/w_1$ survives.

## Recomputed leading term

$$\boxed{\,b_W-b_P=\frac{h^4\varphi^3\gamma}{t^2P^2}+O(r^{10})=-\,16\,\alpha^4\beta^4\,\frac{\psi^3\,(tJ+\psi)}{t^{12}J^{10}\theta^2}+O(r^{10})\,}$$

Everything is evaluated at the classical Gaussian point: $t=t_*$, $J=b_*$, $\theta=1-b_*$, $\psi=(1-\rho)\varphi_N(1/t_*)$. Equivalently, with $\tau=1/t_*$,
$$b_W-b_P=-16\alpha^4\beta^4\,\psi^3\tau^{11}(J+\tau\psi)/(J^{10}\theta^2).$$

The difference is strictly negative and of exact order $r^8$. On a ray it is proportional to $\alpha^4\beta^4$. It does **not** vanish at $\alpha=\beta$. My Stage-1 conditional guess $\propto\alpha^2\beta^2(\alpha^2-\beta^2)^2$ was premised on vanishing at $\alpha=\beta$; that premise is false, so the guess is withdrawn.

**Caveats.**
- Signs and orders are by hand, and $O(\cdot)$ terms were tracked only to the stated order.
- Quartic one-row terms ($l^4$) affect $b_W$ and $b_P$ identically at order $r^4$ and enter the difference only at $O(r^{10})$.
- I did not check the existence and nondegeneracy of the solution ($\bar G'\ne0$ holds since $\psi>0$).
