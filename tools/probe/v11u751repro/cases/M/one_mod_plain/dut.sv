package u;
  class ro; endclass
endpackage
module top;
  class c;
    extern function new();
  endclass
  function c::new();
  int a;
  begin int b; b = 1; end
  begin u::ro _l_; _l_ = null; end
  begin int d; d = 1; end
  endfunction
endmodule
