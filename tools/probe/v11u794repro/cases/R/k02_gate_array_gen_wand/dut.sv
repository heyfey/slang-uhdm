`default_nettype wand
module c(input a, output b);
  assign b = a;
endmodule
module top;
  and g1(o1, i1, i2);
  c ua[1:0](.a(x), .b(y));
  if (1) begin : g
    c u(.a(gx), .b(gy));
  end
endmodule
`default_nettype wire
