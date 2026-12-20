package pk;
  class c;
    typedef bit [1:0] m_t;
    function int f(ref m_t a); return a; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
