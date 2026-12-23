typedef enum {E0, E1} e_t;
module top;
  function int g(int a, e_t e = E1); return a; endfunction
  int x, y;
  initial begin x = g(.a(1)); y = g(1, E0); end
endmodule
