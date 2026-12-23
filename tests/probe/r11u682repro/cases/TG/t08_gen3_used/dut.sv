module top(input logic [1:0] a, output logic [1:0] o);
  typedef logic [1:0] t;
  for (genvar i = 0; i < 3; i++) begin : g
    t w [2];
    assign w[0] = a;
    always_comb w[1] = w[0];
  end
  assign o = g[0].w[1];
endmodule
