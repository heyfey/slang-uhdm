typedef enum {A = 5, B = 10, C = 'hFF} e_t;
module top (output int o);
  localparam int N = $bits(e_t);
  e_t v;
  assign v = C;
  assign o = N + v;
endmodule
