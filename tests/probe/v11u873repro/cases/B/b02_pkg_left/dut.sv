package pk; logic x; endpackage
module m(input a, input en, output z);
  rnmos s(pk, a, en);
  initial $display(pk::x);
  assign z = a;
endmodule
