package pk;
  class c;
    typedef bit [3:0] m_t;
    localparam m_t X = $clog2(8);
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
