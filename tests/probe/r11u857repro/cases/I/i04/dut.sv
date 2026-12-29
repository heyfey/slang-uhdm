module top(output reg [1:0] s = 2'b11, input c);
  always @(posedge c) s <= s + 2'd1;
endmodule
