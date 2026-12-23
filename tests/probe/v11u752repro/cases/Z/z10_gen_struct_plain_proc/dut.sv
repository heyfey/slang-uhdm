package pk;
  typedef struct packed { logic d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top #(parameter bit H = 1'b0)(output pk::rsp_t m);
  if (!H) begin : g
    always_comb m = pk::RSP;
  end
endmodule
