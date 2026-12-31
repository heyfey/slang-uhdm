module m(input a, input en, input en2, output z);
  xnor g(n, a, en);
  assign z = a;
endmodule
