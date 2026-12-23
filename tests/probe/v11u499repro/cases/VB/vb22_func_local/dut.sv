typedef enum {A, B} e_t;
function automatic int g();
  e_t l;
  return $bits(l);
endfunction
module top (output int o);
  assign o = g();
endmodule
