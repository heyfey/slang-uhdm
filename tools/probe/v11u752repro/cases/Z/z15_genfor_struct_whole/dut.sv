package pk;
  typedef struct packed { logic d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top(output pk::rsp_t [1:0] m);
  for (genvar i = 0; i < 1; i++) begin : g
    assign m = '{default: pk::RSP};
  end
endmodule
