package p;
  class c;
    typedef bit [1:0] m_t;
    typedef enum m_t {A=2'b00, B=2'b01} m_e;
    localparam m_t D = B;
    function m_t f(); return D; endfunction
  endclass
endpackage
module top;
  p::c h; initial h = new;
endmodule
