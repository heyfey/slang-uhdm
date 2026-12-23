package p;
  class c;
    typedef bit [1:0] m_t;
    localparam m_t D = 2'b01;
    m_t mode;
    extern function new();
  endclass
  function c::new();
    int D;
    D = 1;
    mode = 2'b10;
  endfunction
endpackage
module top;
  p::c h; initial h = new;
endmodule
