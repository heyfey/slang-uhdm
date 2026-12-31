module m(input a, input en, output z);
  rnmos s(n, a, en);
  initial $display(m.n);
  assign z = a;
endmodule
