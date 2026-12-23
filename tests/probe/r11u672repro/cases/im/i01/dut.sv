package p;
  parameter int A = 3;
endpackage
module top(output int o);
  import p::*;
  assign o = A;
endmodule
