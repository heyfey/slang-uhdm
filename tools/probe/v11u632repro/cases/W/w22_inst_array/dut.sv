module leaf(input [1:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input [3:0] m, input [1:0] k, output [1:0] r);
  leaf ux[1:0] ({m[3:2], m[1:0]}, k, r);
endmodule
