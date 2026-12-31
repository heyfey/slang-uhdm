class C; static int n; endclass
module m(input a, input en, output z);
  rnmos s(n, a, en);
  initial $display(C::n);
  assign z = a;
endmodule
