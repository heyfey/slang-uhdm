package p;
  parameter int P = 4'bz1;
endpackage
module top(output int o);
  assign o = p::P;
endmodule
