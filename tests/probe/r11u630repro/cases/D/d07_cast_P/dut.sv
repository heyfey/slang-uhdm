package p;
  parameter logic [2:0] P = 3'(3'h1);
endpackage
module top(output int o);
  import p::*;
  logic [P:0] x = '1;
  assign o = int'(x);
endmodule
