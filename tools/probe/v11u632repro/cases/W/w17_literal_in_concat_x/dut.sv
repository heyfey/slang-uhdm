module leaf(input [1:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input k, output r);
  leaf ux({1'bx, m0}, k, r);
endmodule
