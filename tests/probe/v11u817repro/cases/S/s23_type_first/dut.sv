package p;
  parameter int PB = 3;
  parameter int PA = 2;
endpackage
import p::*;
import p::PA;
class C #(type U = int, int N = 1);
  U m;
  int n = N;
endclass
module top;
  C #(byte, 4) c;
endmodule
