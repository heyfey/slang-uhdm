package p;
  parameter logic [2:0] A = 3'({3'({3'h1})});
endpackage
module top(output int o);
  import p::*;
  parameter P = A;
  assign o = 0;
endmodule
