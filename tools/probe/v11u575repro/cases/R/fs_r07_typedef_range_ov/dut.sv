module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < N; i++) r = r + x;
    return r;
  endfunction
  typedef logic [f(2):0] t_t;
  t_t v;
endmodule
module top;
  m #(.N(4)) u();
endmodule
