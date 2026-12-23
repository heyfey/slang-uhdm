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
    begin u::ro _l_; u::ro _k_; _l_ = null; _k_ = null; end
    begin int d; d = 1; end
  endfunction
endpackage
module top; endmodule
