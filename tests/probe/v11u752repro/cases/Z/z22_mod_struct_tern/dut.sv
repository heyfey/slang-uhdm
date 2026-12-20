package pk;
  typedef struct packed { logic [3:0] d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top(input logic s, input pk::rsp_t a, output pk::rsp_t m);
  assign m = s ? a : pk::RSP;
endmodule
