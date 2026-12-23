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
  class env;
    int a;
  endclass
endpackage
import p::*;
module top;
  env e;
  initial e = new;
endmodule
