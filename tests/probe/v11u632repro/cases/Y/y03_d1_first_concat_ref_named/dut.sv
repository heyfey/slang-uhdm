module leaf(input [4:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input m1, input c1, input c2, input c3, input k, output r);
  leaf ux(.pa({{{m0}, m1}, c2, c3, c1}), .pb(k), .qz(r));
endmodule
