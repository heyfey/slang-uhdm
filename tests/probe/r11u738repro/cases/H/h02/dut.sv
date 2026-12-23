package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  parameter t_t On = 4'b0101;
endpackage
module leaf import p::*; (input t_t a, output logic [3:0] b);
  localparam int unsigned N = $bits(t_t) * 3;
  assign b = N;
endmodule
module dut import p::*; (input t_t a, output logic [3:0] b);
  leaf u (.a(a), .b(b));
endmodule
