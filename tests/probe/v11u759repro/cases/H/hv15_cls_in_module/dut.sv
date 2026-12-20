module top;
  class c;
    typedef bit [1:0] m_t;
    function int f(); m_t x; x = 1; return x; endfunction
  endclass
  c h; initial h = new;
endmodule
