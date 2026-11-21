module top (output int o);
  typedef enum {A, B} e_t;
  localparam e_t E = A;
  localparam int N = $bits(E);
  assign o = N;
endmodule
