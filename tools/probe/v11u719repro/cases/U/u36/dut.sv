typedef struct { real r; bit [7:0] data; } us_t;
typedef us_t a1_t;
nettype a1_t n1_t;
module child (input n1_t i [2]);
endmodule
module top;
  n1_t a [2];
  child c (.i(a));
endmodule
