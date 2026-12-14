package pkg;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t DEF = 32'hac533bf4;
endpackage
module dut #(parameter pkg::t P = pkg::DEF) (output logic [31:0] o);
  assign o = P;
endmodule
