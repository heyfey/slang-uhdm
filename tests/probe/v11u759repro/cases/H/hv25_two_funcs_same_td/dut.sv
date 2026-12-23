package pk;
  class c;
    typedef bit [1:0] m_t;
    function int f(); m_t x; x = 1; return x; endfunction
    function int g(); m_t y; y = 2; return y; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
