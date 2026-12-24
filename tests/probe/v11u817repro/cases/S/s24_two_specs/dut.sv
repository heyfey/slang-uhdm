package p;
  parameter int PB = 3;
  parameter int PA = 2;
endpackage
import p::*;
import p::PA;
class C #(int N = 1, type U = int, int M = 2);
  U m;
  int n = N + M;
endclass
module top;
  C #(3, byte, 4) c;
  C #(5, shortint, 6) d;
  C e;
endmodule
