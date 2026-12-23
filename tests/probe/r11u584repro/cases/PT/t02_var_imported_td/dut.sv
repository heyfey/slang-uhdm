package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
endpackage
module dut import p::*; (output logic [31:0] o);
  t S;
  assign o = S;
endmodule
