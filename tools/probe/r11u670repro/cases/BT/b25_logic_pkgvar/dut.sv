package p;
  logic [7:0] t;
endpackage
module top(output int o);
  assign o = $bits(p::t);
endmodule
