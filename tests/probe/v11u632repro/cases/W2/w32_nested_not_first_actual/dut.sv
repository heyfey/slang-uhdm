module leaf(input pb, input [2:0] pa, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input m1, input c1, input k, output r);
  leaf ux(k, {{m1, m0}, c1}, r);
endmodule
