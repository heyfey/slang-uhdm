package p;
  parameter logic [39:0] A = 40'd5;
endpackage
module top(output int o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
