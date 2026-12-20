package p;
  class b;
    int D;
  endclass
  class c extends b;
    typedef bit [1:0] m_t;
    localparam m_t K = 2'b01;
    function new();
      D = K;
    endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
