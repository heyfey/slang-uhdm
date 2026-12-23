package pk;
  class c;
    localparam int Y = 1;
    typedef bit [1:0] m_t;
    localparam m_t X = Y;
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
