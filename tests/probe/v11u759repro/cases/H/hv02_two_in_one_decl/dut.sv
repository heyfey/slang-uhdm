package pk;
  class c;
    typedef bit [1:0] m_t;
    function int f(); m_t x, y; x = 1; y = x; return y; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
