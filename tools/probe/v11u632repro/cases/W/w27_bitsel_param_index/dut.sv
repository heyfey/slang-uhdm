module leaf(input [1:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top #(parameter int IX = 1) (input [3:0] m, input k, output r);
  leaf ux({m[IX], m[IX+1]}, k, r);
endmodule
