module top(input logic clk, input logic d, output logic q);
  generate
    always @(posedge clk) q <= d;
  endgenerate
endmodule
