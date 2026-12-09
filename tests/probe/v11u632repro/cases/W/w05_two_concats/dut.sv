module leaf(input [1:0] pa, input pb, input [1:0] pc, output qz);
  assign qz = ^pa ^ pb ^ ^pc;
endmodule
module top(input m0, input m1, input k2, input n0, input n1, output r);
  leaf ux({m1, m0}, k2, {n1, n0}, r);
endmodule
