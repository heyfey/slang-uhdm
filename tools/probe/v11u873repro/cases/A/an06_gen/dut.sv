module m(input a, output z, output y);
  assign n = a;
  if (1) begin : gb
    buf g1(z, n);
  end
  buf g2(y, n);
endmodule
