package p;
  parameter logic [2:0] A = 3'd5;
endpackage
module top(output logic [15:0] o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
