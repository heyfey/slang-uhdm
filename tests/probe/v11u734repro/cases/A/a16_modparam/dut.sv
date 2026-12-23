package p;
  parameter int W = 8;
  typedef logic [W-1:0] t;
endpackage
module dut import p::*; #(parameter t P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
