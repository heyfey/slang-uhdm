package p;
  time t;
endpackage
module top(output int o);
  import p::*;
  assign o = $bits(t);
endmodule
