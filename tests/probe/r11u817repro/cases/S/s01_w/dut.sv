package p;
  parameter int PB = 3;
  parameter int PA = 2;
  int v;
endpackage
import p::*;
class item; int d; endclass
class C #(type T = item, type U = item);
  T m;
endclass
class env;
  C #(item, byte) comp;
endclass
module top; env e; endmodule
