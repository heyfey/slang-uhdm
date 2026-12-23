package pkg;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t DEF = 32'hac533bf4;
endpackage
module dut import pkg::*; #(parameter t P = 32'h5) (output logic [W-1:0] o);
  assign o = P;
endmodule
