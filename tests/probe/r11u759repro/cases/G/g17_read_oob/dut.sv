package p;
  class c;
    typedef bit [1:0] m_t;
    localparam m_t D = 2'b01;
    extern function m_t f();
  endclass
  function c::m_t c::f(); return D; endfunction
endpackage
module top;
  p::c h; initial h = new;
endmodule
