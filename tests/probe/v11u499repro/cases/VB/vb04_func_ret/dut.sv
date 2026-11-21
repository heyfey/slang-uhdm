typedef enum {A, B, C} e_t;
function automatic e_t f(int i);
  return e_t'(i);
endfunction
module top (output int o);
  assign o = $bits(f(1));
endmodule
