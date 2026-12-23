package pk;
  class c #(int W = 2);
    typedef bit [W-1:0] m_t;
    function int f(); m_t x; x = 1; return x; endfunction
  endclass
endpackage
module top;
  pk::c #(3) h; initial h = new;
endmodule
