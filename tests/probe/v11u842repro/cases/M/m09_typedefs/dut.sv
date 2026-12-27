`define TD typedef logic [1:0] x_t; typedef logic [2:0] i_t;
module top(output logic [7:0] o);
  typedef logic [0:0] j0_t;
  `TD
  typedef logic [3:0] j_t;
  j0_t a; x_t b; i_t c; j_t d;
  assign a = '0; assign b = '0; assign c = '0; assign d = '0;
  assign o = {a, b, c, d};
endmodule
