module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;
  endfunction
  typedef enum logic [f(2):0] { EA, EB } e_t;
  e_t v;
endmodule
module top;
  m #(.N(4)) u();
endmodule
