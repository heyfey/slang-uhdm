typedef struct { real r; bit [7:0] data; } us_t;
typedef us_t a1_t;
typedef struct { a1_t inner; int k; } outer_t;
module top;
  outer_t v;
endmodule
