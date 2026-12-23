package pk;
  typedef struct packed { logic d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top #(parameter bit H = 1'b0)(output pk::rsp_t [1:0] m [3]);
  if (!H) begin : g
    assign m[1] = '{default: pk::RSP};
  end
endmodule
