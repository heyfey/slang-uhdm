package p;
  class res #(type T=int);
    T v;
  endclass
  res#(int) pv;
endpackage
import p::*;
package q;
  import p::*;
  class env;
    int a;
  endclass
endpackage
module top;
  q::env e;
  initial e = new;
endmodule
