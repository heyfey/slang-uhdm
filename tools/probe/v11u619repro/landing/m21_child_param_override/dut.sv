package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); localparam int unsigned V = 4; endpackage
module child import p::*; #(parameter int K = 2) (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  typedef logic [K-1:0] k_t;
  t_t x; k_t z;
  assign x = a; assign z = a[K-1:0]; assign o = x;
endmodule
module dut(input logic [9:0] a, output logic [9:0] o, output logic [9:0] o2);
  child #(.K(3)) u1(.a(a), .o(o));
  child #(.K(5)) u2(.a(a), .o(o2));
endmodule
