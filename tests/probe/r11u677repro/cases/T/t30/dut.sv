package p;
  parameter logic [7:0] A = 1;
endpackage
module top(output logic [15:0] o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
