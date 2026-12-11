package p;
  time t;
endpackage
module top(output int o);
  assign o = $bits(p::t);
endmodule
