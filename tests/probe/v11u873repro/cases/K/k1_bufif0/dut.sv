module m(input a, input en, input en2, output z);
  bufif0 g(n, a, en);
  assign z = a;
endmodule
