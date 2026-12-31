module m(input a, input en, output z);
  rnmos s(z, n, en);
  initial $display(n);
endmodule
