module top;
  typedef bit [1:0] m_t;
  class c;
    localparam m_t D = 2'b01;
  endclass
  c h; initial h = new;
endmodule
