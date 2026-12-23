package pk;
  class c;
    typedef bit [1:0] m_t;
    m_t m;
    function m_t f(); m_t r; r = m; return r; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
