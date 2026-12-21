`define RD(TYPE) \
  res#(TYPE) x;
package p;
  class res #(type T=int);
    T v;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    `RD(int)
  endfunction
endpackage
import p::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
