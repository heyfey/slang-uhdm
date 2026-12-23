typedef enum {A, B, C} e_t;
module sub #(parameter e_t E = B) (output int o);
  assign o = E;
endmodule
module top (output int o);
  sub #(.E(C)) u(o);
endmodule
