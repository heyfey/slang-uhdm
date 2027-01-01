// landing 878 z03: switch and gate primitives: with and without a name, arrays, strengths and delays
module top (input a, input b, input g, output y, output [1:0] v, inout t);
  wire n1, n2;
  nmos (n1, a, g);
  pmos p1 (n2, b, g);
  rnmos #(2) r1 (y, n1, g);
  rpmos (y, n2, g);
  cmos c1 (t, a, g, b);
  tranif1 t1 (t, n1, g);
  and (strong0, weak1) #(1, 2) a1 [1:0] (v, {a, b}, g);
  bufif0 b0 (n1, b, g), b1 (n2, a, g);
endmodule
