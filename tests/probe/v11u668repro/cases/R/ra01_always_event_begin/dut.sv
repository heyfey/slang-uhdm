module top(input logic clk, input logic d, output logic q);
  generate
    always @(posedge clk) begin q <= d; end
  endgenerate
endmodule
