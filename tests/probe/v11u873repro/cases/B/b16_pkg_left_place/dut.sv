package pk; logic x; endpackage
module m(input a, input en, output z2);
  rnmos s(pk, a, en);
  initial $display(pk::x);
  and g(z2, pk, a);
endmodule
