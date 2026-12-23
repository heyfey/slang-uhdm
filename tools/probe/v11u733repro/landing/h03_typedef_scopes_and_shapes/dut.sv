package pk;
  typedef int unsigned ptab_t [2][3];
endpackage
typedef int unsigned utab_t [2][3];
module dut #(parameter int unsigned N = 2, parameter int unsigned W = 3)
  (output logic [7:0] o [9]);
  typedef int unsigned tab_t [N][W];
  typedef tab_t alias_t;
  typedef int unsigned rng_t [0:N-1][0:W-1];
  typedef int unsigned expr_t [N+1][W*2];
  typedef logic [7:0] vec_t [N][W];
  typedef int unsigned row_t [W];
  function automatic tab_t f0(input int unsigned s);
    tab_t a;
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = i + s;
    return a;
  endfunction
  function automatic alias_t f1(input int unsigned s);
    alias_t a;
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = i + s;
    return a;
  endfunction
  function automatic rng_t f2(input int unsigned s);
    rng_t a;
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = i + s;
    return a;
  endfunction
  function automatic expr_t f3(input int unsigned s);
    expr_t a;
    for (int unsigned m = 0; m < N + 1; m++)
      for (int unsigned i = 0; i < W * 2; i++) a[m][i] = i + s;
    return a;
  endfunction
  function automatic vec_t f4(input int unsigned s);
    vec_t a;
    for (int unsigned m = 0; m < N; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = 8'(i + s);
    return a;
  endfunction
  function automatic row_t f5(input int unsigned s);
    row_t a;
    for (int unsigned i = 0; i < W; i++) a[i] = i + s;
    return a;
  endfunction
  function automatic pk::ptab_t f6(input int unsigned s);
    pk::ptab_t a;
    for (int unsigned m = 0; m < 2; m++)
      for (int unsigned i = 0; i < 3; i++) a[m][i] = i + s;
    return a;
  endfunction
  function automatic utab_t f7(input int unsigned s);
    utab_t a;
    for (int unsigned m = 0; m < 2; m++)
      for (int unsigned i = 0; i < 3; i++) a[m][i] = i + s;
    return a;
  endfunction
  localparam tab_t A = f0(1);
  localparam alias_t B = f1(2);
  localparam rng_t C = f2(3);
  localparam expr_t D = f3(4);
  localparam vec_t E = f4(5);
  localparam row_t F = f5(6);
  localparam pk::ptab_t G = f6(7);
  localparam utab_t H = f7(8);
  localparam row_t I [2] = '{f5(1), f5(2)};
  assign o[0] = 8'(A[1][2]);
  assign o[1] = 8'(B[1][2]);
  assign o[2] = 8'(C[1][2]);
  assign o[3] = 8'(D[2][5]);
  assign o[4] = E[1][2];
  assign o[5] = 8'(F[2]);
  assign o[6] = 8'(G[1][2]);
  assign o[7] = 8'(H[1][2]);
  assign o[8] = 8'(I[1][2]);
endmodule
