module leaf(input pb, output qz, input [1:0] pa);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input m1, input k2, output r);
  leaf ux(k2, r, {m1, m0});
endmodule
