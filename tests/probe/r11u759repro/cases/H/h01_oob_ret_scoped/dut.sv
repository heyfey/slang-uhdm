package p;
  class c;
    typedef bit [1:0] m_t;
    extern function m_t f();
  endclass
  function c::m_t c::f(); return 2'b01; endfunction
endpackage
module top;
  p::c h; initial h = new;
endmodule
