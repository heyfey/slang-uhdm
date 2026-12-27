module m(i, o);
  input i;
  output o;
  bit i;
  bit o;
  assign o = i;
endmodule

module top(input a, output b);
  m u(a, b);
endmodule
