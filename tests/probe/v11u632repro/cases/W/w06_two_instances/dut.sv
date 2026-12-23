module leaf(input [1:0] pa, output qz);
  assign qz = ^pa;
endmodule
module top(input m0, input m1, input n0, input n1, output r, output s);
  leaf ux({m1, m0}, r), uy({n0, n1}, s);
endmodule
