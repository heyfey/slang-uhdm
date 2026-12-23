package pk;
  class c;
    typedef bit [1:0] m_t;
    function int f(m_t a = 2'd1); return a; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
