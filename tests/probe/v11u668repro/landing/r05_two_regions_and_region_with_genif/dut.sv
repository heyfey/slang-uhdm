module top(input logic clk, input logic d, output logic q, output logic r, output logic s);
  generate
    always @(posedge clk) q <= d;
  endgenerate
  generate
    if (1) begin : g
      always @(posedge clk) r <= d;
    end
    always @(posedge clk) s <= d;
  endgenerate
endmodule
