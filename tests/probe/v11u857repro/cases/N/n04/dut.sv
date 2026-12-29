module top(s, t, c);
  input c;
  output [1:0] s;
  output reg [1:0] t = 2'b01;
  reg [1:0] s = 2'b11;
  always @(posedge c) begin s <= s + 2'd1; t <= t + 2'd1; end
endmodule
