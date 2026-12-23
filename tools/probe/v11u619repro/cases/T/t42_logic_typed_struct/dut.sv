package p; localparam logic [7:0] W = 8'd6; endpackage
module dut import p::*; (input logic [6:0] a, output logic [6:0] o);
  typedef struct packed { logic [W-1:0] f; logic b; } s_t;
  s_t x;
  assign x = a; assign o = x;
endmodule
