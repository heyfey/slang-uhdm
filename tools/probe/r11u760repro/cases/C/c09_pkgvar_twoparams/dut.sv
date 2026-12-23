package p;
  class res #(type T=int, int W=4);
    T v;
  endclass
  res#(byte, 8) pv;
endpackage
import p::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
