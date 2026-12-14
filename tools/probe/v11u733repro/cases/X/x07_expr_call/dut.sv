module dut #(parameter int unsigned N = 2, parameter int unsigned W = 3)
  (output logic [7:0] o);
  typedef int unsigned tab_t [N+1][W*2];
  function automatic tab_t f(input int unsigned s);
    tab_t a;
    for (int unsigned m = 0; m < N+1; m++)
      for (int unsigned i = 0; i < W*2; i++) a[m][i] = i + s;
    return a;
  endfunction
  localparam tab_t A = f(1);
  assign o = A[1][2];
endmodule
