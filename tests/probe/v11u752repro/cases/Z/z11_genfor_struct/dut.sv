package pk;
  typedef struct packed { logic d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top(output pk::rsp_t [2:0] m);
  for (genvar i = 0; i < 3; i++) begin : g
    assign m[i] = pk::RSP;
  end
endmodule
