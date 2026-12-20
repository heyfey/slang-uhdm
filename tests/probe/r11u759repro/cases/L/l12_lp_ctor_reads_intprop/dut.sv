package p;
  class c;
    typedef bit [1:0] m_t;
    localparam m_t D = 2'b01;
    int mode;
    function new();
      mode = D;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
