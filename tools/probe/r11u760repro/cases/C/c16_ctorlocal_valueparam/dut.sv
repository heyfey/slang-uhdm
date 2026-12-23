package p;
  class res #(int W=4);
    logic [W-1:0] v;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    res#(8) x;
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
