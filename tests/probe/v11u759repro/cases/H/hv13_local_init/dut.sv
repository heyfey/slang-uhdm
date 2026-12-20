package pk;
  class c;
    typedef bit [1:0] m_t;
    function int f(); m_t x = 2'd2; return x; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
