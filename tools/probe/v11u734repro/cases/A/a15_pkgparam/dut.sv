package p;
  parameter int W = 8;
  typedef logic [W-1:0] t;
  parameter t P = '0;
endpackage
module dut import p::*; (output logic [7:0] o);
  assign o = P;
endmodule
