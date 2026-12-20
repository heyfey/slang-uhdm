package pk;
  class c;
    typedef bit [1:0] m_t;
    extern function int f(m_t a);
  endclass
  function int c::f(m_t a); return a; endfunction
endpackage
module top;
  pk::c h; initial h = new;
endmodule
