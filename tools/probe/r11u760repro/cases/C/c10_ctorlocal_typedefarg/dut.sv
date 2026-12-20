package p;
  typedef logic [7:0] byte_t;
  class res #(type T=int);
    T v;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(byte_t) x;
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
