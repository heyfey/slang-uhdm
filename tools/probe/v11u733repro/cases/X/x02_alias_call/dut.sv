module dut #(parameter int unsigned N = 2, parameter int unsigned W = 3)
  (output logic [7:0] o);
  typedef int unsigned tab_t [N][W];
  typedef tab_t alias_t;
  function automatic tab_t f(input int unsigned s);
    tab_t a;
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = i + s;
    return a;
  endfunction
  localparam alias_t A = f(1);
  assign o = A[1][2];
endmodule
