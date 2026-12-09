module leaf(input [1:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input m0, input m1, input k, output r);
  function automatic logic inv(input logic v); return ~v; endfunction
  leaf ux(.pa({m1, m0}), .pb(inv(k)), .qz(r));
endmodule
