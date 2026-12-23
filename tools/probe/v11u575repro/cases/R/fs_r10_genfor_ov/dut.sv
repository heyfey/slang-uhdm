module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < N; i++) r = r + x;
    return r;
  endfunction
  for (genvar g = 0; g < f(2); g++) begin : gl
    logic a;
  end
endmodule
module top;
  m #(.N(4)) u();
endmodule
