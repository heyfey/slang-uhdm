// § repStructPatRebuild557: two items replicated twice
module top;
  struct { int a, b, c, d; } s = '{2{5, 6}};
endmodule
