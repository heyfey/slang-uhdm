interface bif;
  logic sg;
endinterface
module leaf(input [1:0] pa, bif bb, output qz);
  assign qz = ^pa ^ bb.sg;
endmodule
module top(input m0, input m1, output r);
  bif bi0();
  leaf ux({m1, m0}, bi0, r);
endmodule
