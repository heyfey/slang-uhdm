package p;
  class c;
    typedef bit [1:0] m_t;
    extern function void f(m_t a);
  endclass
  function void c::f(m_t a); endfunction
endpackage
module top;
  p::c h; initial h = new;
endmodule
