module leaf(input pb, input [1:0] pa, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input m1, input k2, output r);
  leaf ux(k2, {m1, m0}, r);
endmodule
