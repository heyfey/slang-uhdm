package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); localparam int unsigned V = 4; endpackage
module dut import p::*; (input logic [31:0] a, output logic [31:0] o);
  typedef struct packed { logic [W-1:0] f; logic g; } s_t; s_t x; assign x = a[10:0];
  assign o = a;
endmodule
