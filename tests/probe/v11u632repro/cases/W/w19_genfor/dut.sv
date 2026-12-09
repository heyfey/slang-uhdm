module leaf(input [1:0] pa, input pb, output qz);
  assign qz = ^pa ^ pb;
endmodule
module top(input [3:0] m, input k, output [1:0] r);
  for (genvar gi = 0; gi < 2; gi++) begin : gg
    leaf ux({m[2*gi+1], m[2*gi]}, k, r[gi]);
  end
endmodule
