package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
package q;
  parameter int K = 6;
endpackage
import p::*;
import q::K;
module top; endmodule
