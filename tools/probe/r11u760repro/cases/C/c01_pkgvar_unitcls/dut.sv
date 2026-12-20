package p;
  class res #(type T=int);
    T v;
  endclass
  res#(int) pv;
endpackage
import p::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
