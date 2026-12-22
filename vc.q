/ vc.q - shattering and VC-dimension as algebra over F2, in plain q
/ a class is a list of distinct 0/1 rows: one row per hypothesis, one column per point

/ ---- shattering, by definition
.vc.bits:{(x#2)vs/:til prd x#2}                          / all of F2^x, one row per vector
.vc.sub:{s:where each 1=.vc.bits x; s iasc count each s}  / subsets of til x, smallest first
.vc.shat:{[F;S] (count distinct F[;S])=prd count[S]#2}    / every pattern on S?
.vc.sh:{[F] s:.vc.sub count F 0; s where .vc.shat[F]each s}
.vc.dim:{[F] max count each .vc.sh F}                     / the VC-dimension

/ ---- the algebra: elimination over F2, where addition is <>
.vc.red:{[B;v] {[v;b] $[v b?1b;v<>b;v]}/[v;B]}            / reduce v by the basis B
.vc.ext:{[B;v] w:.vc.red[B;v]; $[any w;B,enlist w;B]}     / extend B if v is new
.vc.mono:{[F;S] all each 1=F[;S]}                         / the monomial x_S, evaluated on F
.vc.std:{[F] s:.vc.sub count F 0;                         / the standard monomials
  s where 0<deltas count each .vc.ext\[();.vc.mono[F]each s]}
.vc.shift:{[F;g] (F+\:g)mod 2}                            / translate the class by g
.vc.span:{[G] distinct"j"$(("f"$.vc.bits count G)mmu"f"$G)mod 2}   / a linear code

/ ---- classes
.vc.thr:{[m] "j"$til[m]>=/:til 1+m}                       / thresholds on m points
.vc.ivl:{[m] distinct raze til[1+m]{[m;i;j]"j"$(til[m]>=i)&til[m]<j}[m]/:\:til 1+m}
.vc.half:{[n] X:"f"$1,'.vc.bits n;                        / one unit, on the corners of a cube
  w:(cross/)(1+n)#enlist -3+til 7;
  distinct"j"$0<(w-\:0.5*0=til 1+n)mmu flip X}
.vc.net2:{[H] g:.vc.half 2;                               / two hidden units, one output
  distinct raze raze H{[g;a;b] g@\:b+2*a}[g]/:\:H}

/ ---- counting
.vc.binom:{[n;k] $[k>n;0f;prd(1f+n-k-til k)%1+til k]}
.vc.sauer:{[m;d] sum .vc.binom[m]each til 1+d}            / most traces at VC-dimension d
.vc.cover:{[m;d] 2*sum .vc.binom[m-1]each til d}          / traces of linear rules, d features
.vc.fluke:{[m;d] 1f&.vc.cover[m;d]%2 xexp m}              / P(some linear rule fits m coin flips)
.vc.gen:{[m;d;e] 1f&4*.vc.sauer[2*m;d]*exp neg m*e*e%8}   / bound on P(gap>e)
.vc.net:{[W;N] 2*W*2 xlog N*exp 1}                        / VC bound: W weights, N threshold units

/ ---- one rule family on one signal: 1 inside at most k intervals, VC-dimension 2k
.vc.fit:{[k;y] p:(til 1+2*k)mod 2;                        / most labels y matched, by one scan
  max{[p;b;v](maxs b)+v=p}[p]/[count[p]#0;y]}

/ ---- one parameter, infinite VC-dimension: sin(w*x)>0 at x = 0.1 0.01 0.001 ...
.vc.sinw:{[y] acos[-1]*1+sum(1-y)*10 xexp 1+til count y}
.vc.sinf:{[m;w] "j"$0<sin w*10 xexp neg 1+til m}
