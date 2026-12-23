module leaf(input [1:0] pa, output qz);
  assign qz = ^pa;
endmodule
module top(input m0, input m1, output r);
  leaf ux({m1, m0}, r);
endmodule
