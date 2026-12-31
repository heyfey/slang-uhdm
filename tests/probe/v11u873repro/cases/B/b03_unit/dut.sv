logic n;
module m(input a, input en, output z);
  rnmos s(n2, a, en);
  initial $display($unit::n);
  assign z = a;
endmodule
