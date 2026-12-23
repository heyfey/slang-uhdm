typedef enum {A, B} e_t;
module top (output int o);
  localparam int W = $bits(e_t) / 8 + 1;
  assign o = W;
endmodule
