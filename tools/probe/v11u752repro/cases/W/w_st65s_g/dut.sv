package pk;
  typedef struct packed { logic [32:0] a; logic [31:0] b; } s_t;
  parameter s_t P = 65'h1;
endpackage
module top #(parameter bit H = 1'b0)(output pk::s_t o);
  if (!H) begin : g
    assign o = pk::P;
  end
endmodule
