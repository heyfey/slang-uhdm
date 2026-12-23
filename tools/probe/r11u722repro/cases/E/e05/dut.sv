package pkg;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t DEF = 32'hac533bf4;
endpackage
module m import pkg::*; #(parameter t P = DEF) (output logic [W-1:0] o);
  assign o = P;
endmodule
module dut (output logic [31:0] o);
  m u (.o(o));
endmodule
