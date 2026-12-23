package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  parameter t_t On = 4'b0101;
endpackage
module dut import p::*; (output logic b);
  assign b = 1'b0;
endmodule
