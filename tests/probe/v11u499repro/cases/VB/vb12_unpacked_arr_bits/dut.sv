typedef enum {A, B} e_t;
module top (output int o);
  localparam int N = $bits(e_t) * 3;
  e_t u [3];
  assign o = $bits(u) + N;
endmodule
