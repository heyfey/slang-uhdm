extern module m(input a, output b);
module m(.*);
  assign b = a;
endmodule
module top;
  wire a, b;
  m i(.a(a), .b(b));
endmodule
