package p;
  class item;
    int k;
  endclass
  class res #(type T=int);
    T v;
  endclass
`include "spec.svh"
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(item) x;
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
