package pk;
  typedef struct packed { logic d; } rsp_t;
  parameter rsp_t RSP = '0;
endpackage
module top #(parameter bit H = 1'b0)(input pk::rsp_t a, output pk::rsp_t [1:0] m);
  if (!H) begin : g
    assign m = {a, pk::RSP};
  end
endmodule
