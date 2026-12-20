package p;
  class c;
    typedef bit [1:0] m_t;
    localparam m_t D = 2'b01;
    int mode;
    extern function new();
  endclass
  function c::new();
    int D;
    D = 1;
    mode = 2;
  endfunction
endpackage
module top;
  p::c h; initial h = new;
endmodule
