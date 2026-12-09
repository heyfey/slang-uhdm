module leaf(input [4:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input [1:0] m, input c1, input c2, input c3, input k, output r);
  leaf ux({{{m[1], m[0]}, c1}, c2, c3}, k, r);
endmodule
