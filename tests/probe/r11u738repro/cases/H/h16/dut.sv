package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  parameter t_t On = 4'b0101;
endpackage
module leaf import p::*; (input logic a, output logic b);
  assign b = a;
endmodule
module dut (input logic a, output logic b);
  leaf u (.a(a), .b(b));
endmodule
