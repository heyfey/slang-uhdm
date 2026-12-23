package pk;
  class c;
    typedef bit [1:0] m_t;
    localparam m_t X = 2'd1;
  endclass
endpackage
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    pk::c h; initial h = new;
  end
endmodule
