module leaf(input [2:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input m1, input m2, input k, output r);
  leaf ux({{m2}, m1, m0}, k, r);
endmodule
