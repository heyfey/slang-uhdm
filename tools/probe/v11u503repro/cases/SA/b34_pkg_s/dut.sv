package p;
  parameter int P = 4'sb1010;
endpackage
module top(output int o);
  assign o = p::P;
endmodule
