package p;
  parameter int A = 3;
endpackage
module sub(output int o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
module top(output int o);
  sub u(o);
endmodule
