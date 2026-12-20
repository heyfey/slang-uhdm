package pk;
  typedef struct packed { logic d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top(output pk::rsp_t [1:0] m [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign m[i] = '{default: pk::RSP};
  end
endmodule
