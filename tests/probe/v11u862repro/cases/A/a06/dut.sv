module m(output integer q, input [3:0] a);
  integer q;
  always @* q = a;
endmodule
