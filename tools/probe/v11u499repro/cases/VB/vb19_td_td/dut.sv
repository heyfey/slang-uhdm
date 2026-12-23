typedef enum {A, B} e_t;
typedef e_t e2_t;
module top (output int o);
  localparam int N = $bits(e2_t);
  assign o = N;
endmodule
