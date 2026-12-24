package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
import p::K;
import p::*;
module top(output int o);
  assign o = K + L;
endmodule
