module top(output int o);
  typedef enum {E0, E1, E2} e_t;
  localparam int P = E1 -> E0;
  assign o = P;
endmodule
