typedef enum integer unsigned {A, B} e_t;
module top (output int o);
  localparam int N = $bits(e_t);
  e_t v;
  assign o = N + $bits(v);
endmodule
