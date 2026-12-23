package up;
  class q #(type T=int, type U=int);
  endclass
  class comp;
    extern function new();
  endclass
  function comp::new();
    bit f;
    begin
      q#(int) tr;
      f = 1;
    end
  endfunction
endpackage
import up::*;
class env;
  comp c;
endclass
module top;
  env e;
  initial e = new;
endmodule
