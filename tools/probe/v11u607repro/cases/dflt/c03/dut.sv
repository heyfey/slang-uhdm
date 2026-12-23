module top #(parameter int P = 5) (input int i, input logic [7:0] v, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  function automatic int h(int x);
    return x + 1;
  endfunction
  typedef enum int {EA = 1, EB = 2} e_t;
  typedef struct packed { int f; } s_t;
  s_t s;
  assign s = '{f: i};
  localparam int L = ~g(1); assign y = L + i;
endmodule
