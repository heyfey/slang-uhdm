`include "defs.svh"
package p;
  class res #(type T=int);
    T v;
  endclass
  `DECL(int, pv)
endpackage
import p::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
