package pk;
  parameter int unsigned RW = 32'd1;
  typedef struct packed {
    logic [RW-1:0] rsp;
  } rsp_t;
  parameter rsp_t RSP_DEFAULT = '0;
endpackage
module top import pk::*; (output pk::rsp_t [1:0] o);
  if (1) begin : g
    assign o = '{default: RSP_DEFAULT};
  end
endmodule
