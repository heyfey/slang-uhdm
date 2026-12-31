module m(input a, input en, input en2, output z);
  cmos g(n, a, en, en2);
  assign z = a;
endmodule
