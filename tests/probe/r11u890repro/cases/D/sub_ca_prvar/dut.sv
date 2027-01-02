module top(input a, output b);
  s u(.a(a), .b(b));
endmodule
module s(input a, output b);
  real rv;
  assign #(rv) b = a;
endmodule
