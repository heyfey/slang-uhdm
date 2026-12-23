package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
endpackage
module dut import p::*; #(parameter t S = 5) (output logic [31:0] o);
  assign o = S;
endmodule
