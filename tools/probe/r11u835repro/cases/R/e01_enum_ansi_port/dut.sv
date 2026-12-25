module top(input logic i, output enum logic [3:0] {SA = 4'd1, SB = 4'd2} state);
  always @(*) state = i ? SB : SA;
endmodule
