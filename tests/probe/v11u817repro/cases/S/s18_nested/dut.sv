package p;
  parameter int PB = 3;
  parameter int PA = 2;
endpackage
import p::*;
import p::PA;
class D #(int Z = 1);
  int z = Z;
endclass
class C #(int N = 1, type U = int, int M = 2);
  U m;
  int n = N + M;
endclass
module top;
  C #(3, D #(4), 5) c;
endmodule
