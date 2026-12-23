package pk;
  typedef struct packed { logic [11:0] req; } req_t;
  typedef struct packed { logic [0:0] rsp; } rsp_t;
  parameter req_t REQ = '0;
  parameter rsp_t RSP = '0;
endpackage
module top import pk::*; (input req_t i, output rsp_t o);
  assign o = RSP;
endmodule
