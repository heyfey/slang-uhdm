package p;
  parameter logic [2:0] A = {2'b01, 1'b1};
endpackage
module top(output int o);
  import p::*;
  parameter P = A;
  assign o = P;
endmodule
