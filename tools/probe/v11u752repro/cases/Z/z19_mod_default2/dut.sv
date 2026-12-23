package pk;
  typedef struct packed { logic d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top(output pk::rsp_t [1:0] m);
  assign m = '{pk::RSP, pk::RSP};
endmodule
