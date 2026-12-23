module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < N; i++) r = r + x;
    return r;
  endfunction
  int y;
  always_comb y = f(2);
endmodule
module top;
  m u();
endmodule
