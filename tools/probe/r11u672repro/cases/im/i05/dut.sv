package p;
  parameter int A = 3;
endpackage
module top(output int o);
  import p::A;
  parameter P = A;
  assign o = P;
endmodule
