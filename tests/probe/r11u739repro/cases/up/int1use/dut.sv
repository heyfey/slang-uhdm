package p;
  parameter int A = 5;
endpackage
import p::*;
module top;
  logic [7:0] o;
  assign o = A;
endmodule
