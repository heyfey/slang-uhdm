package p;
  parameter logic [7:0] A = 1;
endpackage
module top(output int o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
