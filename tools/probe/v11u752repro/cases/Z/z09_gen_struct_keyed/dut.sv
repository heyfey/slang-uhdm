package pk;
  typedef struct packed { logic d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top #(parameter bit H = 1'b0)(output pk::rsp_t [1:0] m);
  if (!H) begin : g
    assign m = '{0: pk::RSP, 1: pk::RSP};
  end
endmodule
