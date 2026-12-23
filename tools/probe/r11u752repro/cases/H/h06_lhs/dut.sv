module child(input logic clk);
  logic [63:0] w [0:7];
endmodule
module top(input logic clk, input logic [31:0] a);
  child u(.clk(clk));
  assign u.w[3][31:0] = a;
endmodule
