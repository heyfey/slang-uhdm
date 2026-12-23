package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); localparam int unsigned V = 4; endpackage
package q; localparam int unsigned W = 6; endpackage
module child import q::*; (input logic [5:0] a, output logic [5:0] o);
  typedef logic [W-1:0] t_t;
  t_t x; assign x = a; assign o = x;
endmodule
module dut import p::*; (input logic [9:0] a, output logic [9:0] o, output logic [5:0] o2);
  typedef logic [W-1:0] t_t;
  t_t x; assign x = a; assign o = x;
  child u(.a(a[5:0]), .o(o2));
endmodule
