package pk;
  typedef struct packed { logic [3:0] rsp; } rsp_t;
  parameter rsp_t P = '0;
endpackage
module top(output pk::rsp_t o);
  always_comb o = pk::P;
endmodule
