module dut #(parameter int unsigned N = 2, parameter int unsigned W = 3)
  (output logic [7:0] o [8]);
  typedef int unsigned tab_t [N][W];
  function automatic tab_t byname(input int unsigned s);
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) byname[m][i] = i + s;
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
  localparam tab_t A = byname(1);
  localparam tab_t B = two(1, 2);
  localparam tab_t C = inc(A);
  localparam tab_t D = inc(two(3, 1));
  localparam tab_t F = '{'{1, 2, 3}, '{4, 5, 6}};
  localparam tab_t G = A;
  localparam tab_t H = two(.k(2), .s(2));
  localparam int unsigned S = B[1][2];
  assign o[0] = 8'(A[0][1]);
  assign o[1] = 8'(B[1][2]);
  assign o[2] = 8'(C[1][0]);
  assign o[3] = 8'(D[0][2]);
  assign o[4] = 8'(F[1][1]);
  assign o[5] = 8'(G[1][1]);
  assign o[6] = 8'(H[0][0]);
  assign o[7] = 8'(S);
endmodule
