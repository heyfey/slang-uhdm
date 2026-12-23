package pk;
  class o;
    class c;
    typedef bit [1:0] m_t;
      function int f(); m_t x; x = 1; return x; endfunction
    endclass
  endclass
endpackage
module top;
  pk::o::c h; initial h = new;
endmodule
