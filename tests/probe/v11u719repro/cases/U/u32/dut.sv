typedef struct { real r; bit [7:0] data; } us_t;
nettype us_t n1_t;
module child (input us_t i);
endmodule
module top;
  n1_t a;
  child c0 (.i(a));
  child c1 (.i(a));
endmodule
