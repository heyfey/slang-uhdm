`define ND wire [1:0] x; wire [2:0] i;
module top(output logic [7:0] o);
  wire j0;
  `ND
  wire [3:0] j;
  assign j0 = 1'b0; assign x = 2'b0; assign i = 3'b0; assign j = 4'b0;
  assign o = {j0, x, i, j};
endmodule
