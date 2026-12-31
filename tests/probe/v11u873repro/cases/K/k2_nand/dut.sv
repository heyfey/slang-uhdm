module m(input a, input en, input en2, inout z);
  nand g(z, n, en);
  assign z = a;
endmodule
