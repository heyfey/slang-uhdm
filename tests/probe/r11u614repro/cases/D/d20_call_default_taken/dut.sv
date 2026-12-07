typedef enum {E0, E1} e_t;
module top;
  function int g(int a, e_t e = E1); return a; endfunction
  int x;
  initial x = g(1);
endmodule
