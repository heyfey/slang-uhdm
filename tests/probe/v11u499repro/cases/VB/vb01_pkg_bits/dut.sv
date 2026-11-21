package p;
  typedef enum {A, B, C} e_t;
endpackage
module top (output int o);
  localparam int N = $bits(p::e_t);
  assign o = N;
endmodule
