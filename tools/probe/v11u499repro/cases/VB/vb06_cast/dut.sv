typedef enum {A, B, C} e_t;
module top (output int o, output e_t e);
  localparam int N = int'(C);
  localparam e_t E = e_t'(1);
  assign o = N;
  assign e = E;
endmodule
