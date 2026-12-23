typedef struct packed { enum {A, B} f; logic [3:0] g; } s_t;
module top (output int o);
  localparam int N = $bits(s_t);
  assign o = N;
endmodule
