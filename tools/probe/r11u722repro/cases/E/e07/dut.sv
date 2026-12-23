package pkg;
  parameter int W = 32;
  typedef logic [31:0] t;
  parameter t DEF = 32'h5;
endpackage
module dut import pkg::*; #(parameter t P = DEF) (output logic [W-1:0] o);
  assign o = P;
endmodule
