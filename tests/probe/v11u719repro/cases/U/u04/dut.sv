typedef struct { real r; bit [7:0] data; } us_t;
typedef us_t a1_t;
module m (input a1_t i, output a1_t o);
  assign o = i;
endmodule
module top;
  a1_t x, y;
  m u (.i(x), .o(y));
endmodule
