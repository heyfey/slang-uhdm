package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 7;
endpackage
import p::K;
import p::*;
module top(output int o);
  localparam int L = 2;
  assign o = L + K;
endmodule
