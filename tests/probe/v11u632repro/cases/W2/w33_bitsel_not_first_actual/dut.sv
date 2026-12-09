module leaf(input pb, input [1:0] pa, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input [1:0] m, input k, output r);
  leaf ux(k, {m[0], m[1]}, r);
endmodule
