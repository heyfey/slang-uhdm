module top();
  function integer f(input integer x);
    integer t; t = x * 7; f = t;
  endfunction
  typedef struct packed { logic [31:0] a; } s_t;
  localparam s_t P = '{a: f(3)};
endmodule
