`define WRAP(x) begin x end
package u;
  class ro; endclass
endpackage
package p;
  class c;
    extern function new();
  endclass
  function c::new();
    int a;
    begin int b; b = 1; end
    `WRAP(u::ro _q_; _q_ = null;)
    begin int d; d = 1; end
  endfunction
endpackage
module top; endmodule
