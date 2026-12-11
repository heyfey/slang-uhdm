module top(input logic clk, input logic d, output logic q, output logic r, output logic s);
  generate
    always_ff @(posedge clk) begin q <= d; end
  endgenerate
  always_ff @(posedge clk) r <= d;
  generate
    initial s = 1'b0;
    always_comb begin end
  endgenerate
endmodule
