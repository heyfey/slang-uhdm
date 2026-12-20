package p;
  class c;
    typedef bit [1:0] m_t;
    extern function new();
  endclass
  function c::new();
    m_t mode;
    mode = 2'b01;
  endfunction
endpackage
module top;
  p::c h; initial h = new;
endmodule
