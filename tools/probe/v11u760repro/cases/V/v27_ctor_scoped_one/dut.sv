package gp;
  typedef bit [7:0] byte_t;
  class res #(type T = int, int W = 4);
    T val;
  endclass
  class holder;
    extern function new();
  endclass
  function holder::new();
    res #(gp::byte_t) tmp;
    tmp = null;
  endfunction
endpackage
import gp::*;
class env;
  int a;
endclass
module top;
  env e;
  initial e = new;
endmodule
