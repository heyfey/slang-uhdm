package pk;
  typedef struct packed { logic [3:0] rsp; } rsp_t;
  parameter rsp_t P = 4'h5;
endpackage
module top(output pk::rsp_t o);
  assign o = pk::P;
endmodule
