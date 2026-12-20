package pk;
  class c;
    typedef bit [1:0] m_t;
    int v;
    function new(m_t a = 0); v = a; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
