package p; localparam logic [7:0] W = 8'd6; endpackage
module dut import p::*; (input logic [5:0] a, output logic [5:0] o);
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a; assign o = x;
endmodule
