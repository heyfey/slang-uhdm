package pk;
  parameter int unsigned RW = 32'd4;
  typedef struct packed {
    logic [RW-1:0] rsp;
  } rsp_t;
  parameter rsp_t RSP_DEFAULT = 4'h5;
endpackage
module top(output pk::rsp_t [1:0] o);
  if (1) begin : g
    assign o = '{default: pk::RSP_DEFAULT};
  end
endmodule
