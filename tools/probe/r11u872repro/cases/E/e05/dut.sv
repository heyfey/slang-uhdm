extern module m(a, b);
module top;
  wire a, b;
  m u(.*);
endmodule
