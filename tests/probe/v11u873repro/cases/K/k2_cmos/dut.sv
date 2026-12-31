module m(input a, input en, input en2, inout z);
  cmos g(z, n, en, en2);
  assign z = a;
endmodule
