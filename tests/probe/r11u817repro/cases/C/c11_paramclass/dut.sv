package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
import p::K;
class C #(int W = 1);
  int x;
endclass
module top; C #(2) c; endmodule
