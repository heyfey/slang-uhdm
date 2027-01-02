module test(output var [1:0] a, input [1:0] b);
  always @* a = b;
endmodule
