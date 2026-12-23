package p;
  class c;
    typedef bit [1:0] m_t;
    m_t m;
    function new(m_t mode = 2'b01);
      m = mode;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
