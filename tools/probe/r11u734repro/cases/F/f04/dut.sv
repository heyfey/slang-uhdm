package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  typedef logic [W-1:0][1:0] t2;
endpackage
module top import p::*; #(parameter t P = 32'h1, parameter t2 Q = 64'h2) (output logic [95:0] o);
  assign o = {P, Q};
endmodule
