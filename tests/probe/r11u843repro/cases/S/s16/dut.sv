module top(output [39:0] o);
  genvar i;
  for (i = 0; i < 3; i = i + 1) begin : g
    wire [39:0] w = "AB";
  end
  assign o = g[1].w;
endmodule
