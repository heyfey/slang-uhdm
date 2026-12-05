module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;
  endfunction
  typedef struct packed { logic [f(2):0] a; logic b; } s_t;
  s_t v;
endmodule
module top;
  m #(.N(4)) u();
endmodule
