package p;
  parameter W = 8;
  parameter U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == U;
endmodule
