`default_nettype tri0
module c(input a, output b);
  assign b = a;
endmodule
module top;
  if (1) begin : g
    c u(.a(gx), .b(gy));
  end
endmodule
`default_nettype wire
