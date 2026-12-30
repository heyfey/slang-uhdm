module m(output signed [3:0] q, input [3:0] a);
  reg [3:0] q;
  always @* q = a;
endmodule
