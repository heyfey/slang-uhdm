package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  parameter t_t On = 4'b0101;
endpackage
module dut (output logic b);
  assign b = p::On[0];
endmodule
