module m(input a, input en, input en2, inout z);
  xnor g(z, n, en);
  assign z = a;
endmodule
