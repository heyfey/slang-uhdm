extern module m (input a, output b);
module top;
  wire a, b;
  m mm (.a(a), .b(b));
endmodule
