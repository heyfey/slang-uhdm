module top(input logic clk, input logic d, output logic q);
  reg q_reg = 1'b0;
  always @(posedge clk) q_reg <= d;
  assign q = q_reg;
endmodule
