module top(output [7:0] o);
  genvar i;
  for (i = 0; i < 3; i = i + 1) begin : g
    wire [3:0] w = 6'h2e;
  end
  assign o = g[2].w;
endmodule
