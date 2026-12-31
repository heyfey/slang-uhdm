module m(input a, output z, output y);
  assign n = a;
`include "kept.svh"
  buf g2(y, n);
endmodule
