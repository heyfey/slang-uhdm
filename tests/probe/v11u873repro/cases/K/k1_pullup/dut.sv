module m(input a, input en, input en2, output z);
  pullup g(n);
  assign z = a;
endmodule
