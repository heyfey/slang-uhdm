typedef enum {A, B} e_t;
module top (output int o, output int q);
  e_t arr [4];
  assign o = $size(arr);
  assign q = $bits(arr);
endmodule
