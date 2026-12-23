module leaf(input [1:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input m1, input k, output r);
  leaf ux(.pa({m1, m0}), .pb(k), .qz(r));
endmodule
