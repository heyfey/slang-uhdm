package p;
  class res #(type T=int);
    T v;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(int) x;
  endfunction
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
