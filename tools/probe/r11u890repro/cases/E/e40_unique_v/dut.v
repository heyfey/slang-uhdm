module top(input [1:0] a, output reg b);
  always @* unique case (a) 2'd0: b = 1'b0; default: b = 1'b1; endcase
endmodule
