package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); localparam int unsigned V = 4; endpackage
module leaf import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a; assign o = x;
endmodule
module mid(input logic [9:0] a, output logic [9:0] o); leaf u(.a(a), .o(o)); endmodule
module dut(input logic [9:0] a, output logic [9:0] o, output logic [9:0] o2);
  mid m1(.a(a), .o(o));
  mid m2(.a(a), .o(o2));
endmodule
