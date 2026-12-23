module c(input a, output b);
  assign b = a;
endmodule
module w;
  for (genvar i = 0; i < 2; i++) begin : g
    c u(.a(x), .b(y));
  end
endmodule
module top;
  w ws[1:0]();
endmodule
