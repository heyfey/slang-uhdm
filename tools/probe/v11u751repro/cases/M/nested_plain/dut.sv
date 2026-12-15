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
    begin int z; begin u::ro _x_; _x_ = null; end begin u::ro _y_; _y_ = null; end end
    begin int d; d = 1; end
  endfunction
endpackage
module top; endmodule
