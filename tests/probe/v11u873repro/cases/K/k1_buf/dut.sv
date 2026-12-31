module m(input a, input en, input en2, output z);
  buf g(n, a);
  assign z = a;
endmodule
