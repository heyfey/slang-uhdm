module m #(parameter W = 4) (output [W-1:0] q, input [3:0] a);
  reg [3:0] q;
  always @* q = a;
endmodule
