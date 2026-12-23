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
module top;
  import p::*;
  class env;
    int a;
  endclass
  env e;
  initial e = new;
endmodule
