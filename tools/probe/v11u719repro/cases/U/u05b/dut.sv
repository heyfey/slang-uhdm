typedef struct { real r; bit [7:0] data; } us_t;
module top;
  function automatic us_t f(input us_t a);
    return a;
  endfunction
  us_t v, w;
  always_comb w = f(v);
endmodule
