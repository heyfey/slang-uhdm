package p;
  parameter int A = 5;
endpackage
import p::*;
module top(output int o);
  assign o = A;
endmodule
