module child(input logic clk);
  logic [63:0] w [0:7];
endmodule
module top(input logic clk, input logic [31:0] a);
  child u(.clk(clk));
  always @(posedge clk) u.w[3][31:0] <= a;
endmodule
