package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
import p::K;
module top(output int o);
  assign o = 1;
endmodule
