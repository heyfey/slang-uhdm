package pk; logic n; endpackage
module m(input a, output z);
  and g(n, a, a);
  initial $display(pk::n);
  assign z = n;
endmodule
