package pk;
  class c;
    typedef bit [1:0] m_t;
    function int f(); int s; for (m_t i = 0; i < 2; i++) s += i; return s; endfunction
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
