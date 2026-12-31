package pk; logic n; endpackage
module m(input a, input en, output z);
  rnmos s(n, a, en);
  initial $display(pk::n);
  assign z = a;
endmodule
