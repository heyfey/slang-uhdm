package p;
  class c;
    typedef bit [1:0] m_t;
    localparam m_t D = 2'b01;
    m_t mode;
    function new();
      mode = D;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
