module leaf(input [1:0] pa, input pb, input [3:0] pc, output qz);
  assign qz = ^pa ^ pb ^ ^pc;
endmodule
module top(input m0, input m1, output r);
  leaf ux({m1, m0}, 1'b1, 4'hA, r);
endmodule
