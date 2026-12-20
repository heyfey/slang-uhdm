package pk;
  typedef struct packed { logic [3:0] rsp; } rsp_t;
  parameter rsp_t P = '0;
endpackage
module sub import pk::*; (input rsp_t i, output rsp_t o);
  assign o = i;
endmodule
module top import pk::*; (output pk::rsp_t o);
  sub u(.i(P), .o(o));
endmodule
