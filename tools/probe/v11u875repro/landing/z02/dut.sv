// landing 875 z02: typedef'd, signed and local parameters as indexes; an index inside an operation
module top (input [15:0] v, input w, output o1, output o2, output o3, output o4);
  typedef logic [3:0] idx_t;
  parameter idx_t A = 4'd9;
  parameter signed [3:0] B = 4'sd3;
  localparam [3:0] C = 4'd6;
  parameter integer D = 2;
  assign o1 = v[A] & 1'b1;
  assign o2 = v[B + 1];
  assign o3 = v[C] & w;
  assign o4 = v[D];
endmodule
