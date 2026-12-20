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
class env extends comp;
  function new(); super.new(); endfunction
endclass
module top;
  env e;
  initial e = new;
endmodule
