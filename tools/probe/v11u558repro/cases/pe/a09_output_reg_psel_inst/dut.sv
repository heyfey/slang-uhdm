module sub(.q(r[1:0]), clk);
  input clk;
  output reg [3:0] r;
  always @(posedge clk) r <= r + 1;
endmodule
module top(input logic clk, output logic [1:0] q);
  sub u(.q(q), .clk(clk));
endmodule
