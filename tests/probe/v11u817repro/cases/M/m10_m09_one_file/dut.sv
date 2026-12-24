package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
import p::K;
module top; endmodule
import p::*;
module other; endmodule
