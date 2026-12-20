package pk;
  parameter int unsigned RW = 32'd4;
  typedef struct packed {
    logic [RW-1:0] rsp;
  } rsp_t;
  parameter rsp_t RSP_DEFAULT = '0;
  parameter rsp_t RSP_FIVE = 4'h5;
  parameter logic [3:0] V_ZERO = '0;
endpackage
module top(output pk::rsp_t [1:0] o);
  assign o = '{default: pk::RSP_DEFAULT};
endmodule
