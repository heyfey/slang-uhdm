package pkg;
  parameter int W = 32;
  typedef logic [W:0] t;
  parameter t DEF = 33'h5;
endpackage
module dut import pkg::*; #(parameter t P = DEF) (output logic [W:0] o);
  assign o = P;
endmodule
