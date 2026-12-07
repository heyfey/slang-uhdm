typedef logic [3:0] d_t;
module top;
  typedef logic [7:0] d_t;
  d_t x;
  assign x = 8'hff;
  sub s();
endmodule
module sub;
  d_t y;
  assign y = 4'h1;
endmodule
