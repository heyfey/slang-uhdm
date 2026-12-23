package pk;
  class c;
    typedef bit [1:0] m_t;
  endclass
  class d extends c;
    localparam m_t X = 2'd1;
  endclass
endpackage
module top;
  pk::d h; initial h = new;
endmodule
