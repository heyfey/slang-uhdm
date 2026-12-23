package p;
  parameter int P = 5;
endpackage
module top(output logic [31:0] o);
  import p::*;
  assign o = P;
endmodule
