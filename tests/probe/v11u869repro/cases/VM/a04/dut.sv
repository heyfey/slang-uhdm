module top(output int z);
  typedef enum {A, B, C} e_t;
  e_t x;
  assign z = x matches B ? 0 : 2;
endmodule
