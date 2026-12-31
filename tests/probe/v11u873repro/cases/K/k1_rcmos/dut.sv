module m(input a, input en, input en2, output z);
  rcmos g(n, a, en, en2);
  assign z = a;
endmodule
