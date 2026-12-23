package p;
  class res #(type T=int);
    T v;
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    begin
      res#(int) x;
    end
  endfunction
endpackage
import p::*;
class env extends comp;
endclass
module top;
  env e;
  initial e = new;
endmodule
