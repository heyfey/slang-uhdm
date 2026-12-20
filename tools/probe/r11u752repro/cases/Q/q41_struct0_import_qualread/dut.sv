package pk;
  typedef struct packed { logic [3:0] rsp; } rsp_t;
  parameter rsp_t P = '0;
endpackage
module top import pk::*; (output pk::rsp_t o);
  assign o = pk::P;
endmodule
