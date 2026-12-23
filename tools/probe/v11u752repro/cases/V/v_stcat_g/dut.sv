package pk;
  typedef struct packed { logic [2:0] a; logic [4:0] b; } s_t;
  parameter s_t P = {3'd1, 5'd2};
endpackage
module top #(parameter bit H = 1'b0)(output pk::s_t o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule
