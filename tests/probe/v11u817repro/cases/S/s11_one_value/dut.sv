package p;
  parameter int PB = 3;
  parameter int PA = 2;
endpackage
import p::*;
import p::PA;
class C #(int N = 1);
  int n = N;
endclass
module top;
  C #(3) c;
endmodule
