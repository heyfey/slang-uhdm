package p;
  parameter int P = 1'bx;
endpackage
module top(output int o);
  assign o = p::P;
endmodule
