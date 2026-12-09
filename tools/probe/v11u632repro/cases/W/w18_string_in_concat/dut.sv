module leaf(input [8:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input k, output r);
  leaf ux({"A", m0}, k, r);
endmodule
