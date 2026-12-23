// § defPortLowConnRepNet580 — def-view port LowConn binds the definition's own net (held-out cell)
module leaf(input logic clk, input logic a, output logic q);
  always_ff @(posedge clk) q <= a;
endmodule
module top(input logic clk, x, output logic y, z);
  for (genvar i = 0; i < 2; i++) begin : g
    if (i == 1) begin : h
      leaf u(.clk(clk), .a(x), .q(y));
    end
  end
  leaf u2(.clk(clk), .a(x), .q(z));
endmodule
