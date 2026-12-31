module m(input a, input en, input en2, output z);
  bufif1 g(n, a, en);
  assign z = a;
endmodule
