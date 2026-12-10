package p;
  parameter int Q = 3;
  parameter int W = -Q;
endpackage
module dut(output int o);
  import p::*;
  assign o = W;
endmodule
