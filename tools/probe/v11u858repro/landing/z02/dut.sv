module top(input wire clk, input wire [3:0] d, output wire [3:0] q, output wire r);
  phantom p0 (clk, d, q);
  phantom p1 (clk, 4'h5, 1'b0, 3, r);
  for (genvar i = 0; i < 2; i++) begin : g
    wire t;
    phantom_bit pb (.c(clk), .i(d[i]), .o(t));
  end
  if (1) begin : h
    phantom_bit pb (clk, d[3], g[0].t);
  end
endmodule
