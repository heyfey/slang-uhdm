package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t P = '{a: 4'h1, b: 4'h2};
endpackage
module top(output pk::s_t o);
  if (1) begin : g
    assign o = pk::P;
  end
endmodule
