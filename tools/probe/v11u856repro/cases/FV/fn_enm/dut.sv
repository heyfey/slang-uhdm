module top;
  typedef enum {E0, E1, E2} e_t;
  typedef struct packed { logic [3:0] f; } s_t;
  typedef byte b_t;
  int y;
  logic clk;
  function int fq();
    for (e_t i = E0; i != E2; i = e_t'(i + 1)) y = y + 1;
    return y;
  endfunction
endmodule
