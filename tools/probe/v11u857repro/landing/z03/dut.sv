module top(clk, d, q, r, s);
  input clk;
  input [1:0] d;
  output [1:0] q;
  reg [1:0] q = 2'b10;
  output r;
  reg r = 1'b1;
  output reg s = 1'b0;
  always @(posedge clk) begin
    q <= d;
    r <= ^d;
    s <= &d;
  end
endmodule
