package pk;
  parameter int unsigned RW = 32'd1;
  typedef struct packed {
    logic [RW-1:0] rsp;
  } rsp_t;
  parameter rsp_t RSP_DEFAULT = '0;
endpackage
module top(output pk::rsp_t [1:0] o);
  if (0) begin : g
    assign o = '{default: pk::RSP_DEFAULT};
  end else begin : h
    assign o = '0;
  end
endmodule
