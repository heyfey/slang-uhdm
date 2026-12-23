`define M1 begin u::ro _l_; _l_ = null; end
package u;
  class ro; endclass
endpackage
package p;
  class c;
    extern function new();
  endclass
  class e;
    extern function new();
  endclass
  function c::new();
    int a;
    `M1
  endfunction
  function e::new();
    int f;
    begin u::ro _m_; _m_ = null; end
  endfunction
endpackage
module top; endmodule
