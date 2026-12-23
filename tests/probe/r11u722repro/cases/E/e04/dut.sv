package pkg;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t DEF = 32'hac533bf4;
endpackage
module dut import pkg::*; (output logic [W-1:0] o);
  localparam t P = DEF;
  assign o = P;
endmodule
