module m(input a, input en, input en2, output z);
  rnmos g(n, a, en);
  assign z = a;
endmodule
