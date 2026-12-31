module m(input a, output z, output y);
  assign b = 1'b1;
  nodef u(.x(y), .i(b));
  or g(z, a, b);
endmodule
