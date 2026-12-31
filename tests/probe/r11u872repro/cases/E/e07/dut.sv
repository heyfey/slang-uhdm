module m(input a, output b);
  assign b = a;
endmodule
module top;
  wire a, b;
  m u(.a(a), .b(b));
endmodule
extern module m(input a, output b);
