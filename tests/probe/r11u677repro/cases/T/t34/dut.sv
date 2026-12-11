package p;
  parameter logic [7:0] A = 8'd1 + 1;
endpackage
module top(output int o);
  import p::*;
  parameter P = A;
  assign o = 0;
endmodule
