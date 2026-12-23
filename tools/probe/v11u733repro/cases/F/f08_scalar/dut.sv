module dut #(parameter int unsigned N = 2, parameter int unsigned W = 3)
  (output logic [7:0] o);
  typedef int unsigned tab_t [N][W];
  function automatic tab_t byname(input int unsigned s);
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) byname[m][i] = i + s;
  endfunction
  function automatic tab_t one(input int unsigned s);
    tab_t a;
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = i + s;
    return a;
  endfunction
  function automatic tab_t two(input int unsigned s, input int unsigned k);
    tab_t a;
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = i * k + s;
    return a;
  endfunction
  function automatic tab_t inc(input tab_t x);
    tab_t a;
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = x[m][i] + 1;
    return a;
  endfunction
  localparam tab_t A = one(1);
  localparam tab_t B = one(2);
  localparam int unsigned S = B[1][2];
  assign o = S;
endmodule
