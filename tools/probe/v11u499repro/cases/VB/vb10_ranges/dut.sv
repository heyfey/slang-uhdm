typedef enum {R[3], S[2:4]} e_t;
module top (output int o);
  localparam int N = $bits(e_t);
  assign o = N + S3;
endmodule
