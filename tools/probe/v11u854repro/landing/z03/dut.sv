module top(input logic clk, input logic [3:0] d, output logic [3:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [3:0] r;
    for (genvar j = 0; j < 2; j++) begin : h
      logic s;
    end
  end
  always_ff @(posedge clk) begin
    g[0].r <= d;
    g[1].r[2:1] <= d[1:0];
    g[1].h[0].s <= d[3];
  end
  assign g[0].h[1].s = d[0];
  assign q = g[0].r;
endmodule
