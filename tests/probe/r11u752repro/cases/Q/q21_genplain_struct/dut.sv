package pk;
  parameter int unsigned RW = 32'd4;
  typedef struct packed {
    logic [RW-1:0] rsp;
  } rsp_t;
  parameter rsp_t RSP_DEFAULT = '0;
  parameter rsp_t RSP_FIVE = 4'h5;
  parameter logic [3:0] V_ZERO = '0;
endpackage
module top(output pk::rsp_t o);
  if (1) begin : g
    assign o = pk::RSP_DEFAULT;
  end
endmodule
