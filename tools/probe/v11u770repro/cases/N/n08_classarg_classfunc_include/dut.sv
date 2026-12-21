`include "spec.svh"
class env;
  function void f();
    p::G#(p::E) y;
    G2#(E2) x;
  endfunction
endclass
module top;
  env e = new;
endmodule
