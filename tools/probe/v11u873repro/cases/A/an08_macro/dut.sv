`define KEEP(o, i) buf g1(o, i);
module m(input a, output z, output y);
  assign n = a;
  `KEEP(z, n)
  buf g2(y, n);
endmodule
