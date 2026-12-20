package pk;
  typedef struct packed { logic [3:0] d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top(input logic [3:0] a, output logic [3:0] m);
  assign m = a ^ pk::RSP;
endmodule
