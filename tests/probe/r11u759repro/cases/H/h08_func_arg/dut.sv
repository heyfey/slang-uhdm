package p;
  class c;
    typedef bit [1:0] m_t;
    function void f(m_t a); endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
