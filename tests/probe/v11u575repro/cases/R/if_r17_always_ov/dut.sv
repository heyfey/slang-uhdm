module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;
  endfunction
  int y;
  always_comb y = f(2);
endmodule
module top;
  m #(.N(4)) u();
endmodule
