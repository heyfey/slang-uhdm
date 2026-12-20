package pk;
  class c;
    typedef bit [1:0] m_t;
    function int f(); begin m_t x; x = 1; return x; end endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
