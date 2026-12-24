package p;
  parameter int K = 4;
  parameter int L = 5;
endpackage
import p::K;
import p::*;
class C;
  int x;
endclass
module top; C c; endmodule
