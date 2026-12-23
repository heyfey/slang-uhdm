typedef struct { real r; bit [7:0] data; } us_t;
typedef us_t a1_t;
module top;
  function automatic a1_t f(input a1_t a);
    return a;
  endfunction
  a1_t v, w;
  always_comb w = f(v);
endmodule
