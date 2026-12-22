/ dump.q - unit tests for vc.q: q dump.q, then read dumpResults.txt
\l vc.q
.t.L:()
.t.out:{.t.L,:enlist x; -1 x;}
.t.run:{[nm;f] r:@[f;::;{"error: ",x}];
  .t.out $[1b~r;"pass  ";"FAIL  "],nm,$[1b~r;"";"   got ",-3!r];}
.t.near:{[a;b] 1e-6>abs a-b}

.t.run["bits 3: eight vectors";{8=count distinct .vc.bits 3}]
.t.run["sub 4: 16 subsets, smallest first";{(16=count s)&(til 0)~first s:.vc.sub 4}]
.t.run["A1 thresholds: VC 1";{1=.vc.dim .vc.thr 5}]
.t.run["A1 intervals: 16 traces, VC 2";{F:.vc.ivl 5; 16 2~(count F;.vc.dim F)}]
.t.run["A2 intervals: standard = shattered";{F:.vc.ivl 5; (.vc.std F)~.vc.sh F}]
.t.run["A2 unit on the square: 14 traces, 14 standard, 15 shattered";{F:.vc.half 2; 14 14 15~(count F;count .vc.std F;count .vc.sh F)}]
.t.run["A2 fifty random classes: |std|=|F|, std inside sh";{
  all{F:distinct 12 5#60?2; s:.vc.std F; h:.vc.sh F; (count[F]=count s)&all{any y~\:x}[;h]each s}each til 50}]
.t.run["A3 translation: same shattered sets";{F:.vc.ivl 5; all{[F;g](.vc.sh F)~.vc.sh .vc.shift[F;g]}[F]each .vc.bits 5}]
.t.run["A3 Hamming code: 16 words, VC 4, 92 shattered";{
  F:.vc.span(1 0 0 0 1 1 0;0 1 0 0 1 0 1;0 0 1 0 0 1 1;0 0 0 1 1 1 1); 16 4 92~(count F;.vc.dim F;count .vc.sh F)}]
.t.run["B1 unit on the cube: 104 traces, VC 4";{F:.vc.half 3; 104 4~(count F;.vc.dim F)}]
.t.run["B1 net on the square: all 16, VC 4";{F:.vc.net2 .vc.half 2; 16 4~(count F;.vc.dim F)}]
.t.run["B1 XOR: the net has it, the unit does not";{H:.vc.half 2; 01b~(any H~\:0 1 1 0;any(.vc.net2 H)~\:0 1 1 0)}]
.t.run["B1 net on the cube: 254 traces, VC 7";{F:.vc.net2 .vc.half 3; 254 7~(count F;.vc.dim F)}]
.t.run["B1 net on the cube: what it misses is parity";{P:(sum each .vc.bits 3)mod 2; not any(.vc.net2 .vc.half 3)~\:P}]
.t.run["B2 sine: all 256 labellings of 8 points";{all{x~.vc.sinf[8;.vc.sinw x]}each .vc.bits 8}]
.t.run["B3 sauer[5;2] = 16";{.t.near[16;.vc.sauer[5;2]]}]
.t.run["C1 cover: 8 points, 3 features = 58";{.t.near[58;.vc.cover[8;3]]}]
.t.run["C1 fluke: one half at m=2d";{all .t.near[0.5;.vc.fluke'[20 60 200;10 30 100]]}]
.t.run["C2 fit: shatters 2k points";{all{4=.vc.fit[2;x]}each .vc.bits 4}]
.t.run["C2 fit: alternating 5 points beat k=2";{4=.vc.fit[2;1 0 1 0 1]}]
.t.out "C2 in-sample hit rate, 250 coin flips, k=1 2 5 10 25 50: ",-3!{avg{.vc.fit[x;250?2]%250}each 100#x}each 1 2 5 10 25 50
.t.out "C3 days for P(gap>0.1)<=0.05, VC 1 3 11: ",-3!{[d] m:1000*1+til 200; first m where 0.05>=.vc.gen[;d;0.1]each m}each 1 3 11
`:dumpResults.txt 0: .t.L
exit 0
