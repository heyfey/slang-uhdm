module inv(input i, output o);
  assign o = ~i;
endmodule
module top(input a, input en, output z);
  assign n2 = a;
  inv u1(.i(n1), .o(z));
  bufif1 g1(n1, n2, en);
  and g2(n3, a, n2);
  inv u2(.i(n3), .o(n4));
endmodule
