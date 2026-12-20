package pk;
  class c;
    typedef bit [1:0] m_t;
    function void f(m_t a); endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
