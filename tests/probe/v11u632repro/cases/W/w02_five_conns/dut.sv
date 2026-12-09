module leaf(input [1:0] pa, input pb, input pc, input pd, output qz);
  assign qz = ^pa ^ pb ^ pc ^ pd;
endmodule
module top(input m0, input m1, input k2, input k3, input k4, output r);
  leaf ux({m1, m0}, k2, k3, k4, r);
endmodule
