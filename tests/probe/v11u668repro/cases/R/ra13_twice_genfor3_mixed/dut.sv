module m(input logic clk, input logic d, output logic q, output logic r);
  generate
    always_ff @(posedge clk) begin q <= d; end
    always_ff @(posedge clk) r <= d;
  endgenerate
endmodule
module top(input logic clk, input logic d, output logic [3:0] q, output logic [3:0] r);
  m a(.clk(clk), .d(d), .q(q[0]), .r(r[0]));
  for (genvar i = 1; i < 4; i++) begin : g
    m b(.clk(clk), .d(d), .q(q[i]), .r(r[i]));
  end
endmodule
