extern module m(input a, output b);
module top;
  wire a, b;
  m u(.a(a), .b(b));
endmodule
module m(input a, output b);
  assign b = a;
endmodule
