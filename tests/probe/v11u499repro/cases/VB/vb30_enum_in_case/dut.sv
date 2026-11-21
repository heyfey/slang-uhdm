typedef enum {A, B, C} e_t;
module top (input e_t s, output int o);
  always_comb case (s)
    A: o = 1;
    B: o = $bits(s);
    default: o = 0;
  endcase
endmodule
