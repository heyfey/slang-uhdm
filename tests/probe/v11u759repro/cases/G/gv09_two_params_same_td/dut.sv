package pk;
  class c;
    typedef bit [1:0] m_t;
    localparam m_t X = 1;
    localparam m_t Y = 2;
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
