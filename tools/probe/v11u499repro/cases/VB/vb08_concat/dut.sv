typedef enum {A, B} e_t;
module top (output int o);
  localparam int N = $bits({B, 4'h1});
  assign o = N;
endmodule
