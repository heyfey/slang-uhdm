module child(input logic clk);
  logic [63:0] a2 [0:3][0:3];
  always_ff @(posedge clk) a2[0][0] <= a2[0][0] + 64'd1;
endmodule
module top(input logic clk, output logic [31:0] o);
  child u(.clk(clk));
  assign o = u.a2[1][2][31:0];
endmodule
