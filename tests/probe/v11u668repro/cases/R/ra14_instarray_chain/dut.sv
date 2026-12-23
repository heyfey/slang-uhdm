module m2(input logic clk, input logic d, output logic q);
  generate
    always @(posedge clk) begin : nb q <= d; end
  endgenerate
endmodule
module m1(input logic clk, input logic d, output logic q);
  m2 u(.clk(clk), .d(d), .q(q));
endmodule
module top(input logic clk, input logic d, output logic [1:0] q);
  m1 u [1:0] (.clk(clk), .d(d), .q(q));
endmodule
