package pk; logic n; endpackage
module m(input a, input en, output z2);
  rnmos s(n, a, en);
  initial $display(pk::n);
  and g(z2, n, a);
endmodule
