module dut #(parameter int unsigned NR = 2, parameter int unsigned W = 5)
  (output logic [7:0] p [5], output logic [7:0] r, output logic [3:0] u [5], output byte v);
  typedef int unsigned tab_t [NR][W];
  typedef logic [3:0] nib_t [NR][W];
  typedef byte b3_t [2][NR][W];
  function automatic tab_t mk(input int unsigned seed);
    tab_t a;
    for (int unsigned m = 0; m < NR; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = (i * 3 + seed + m) % W;
    return a;
  endfunction
  function automatic tab_t mk0();
    tab_t a;
    for (int unsigned m = 0; m < NR; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = i + m;
    return a;
  endfunction
  function automatic nib_t mkn(input int unsigned seed);
    nib_t a;
    for (int unsigned m = 0; m < NR; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = 4'(i + seed);
    return a;
  endfunction
  function automatic b3_t mk3(input int unsigned seed);
    b3_t a;
    for (int unsigned k = 0; k < 2; k++)
      for (int unsigned m = 0; m < NR; m++)
        for (int unsigned i = 0; i < W; i++) a[k][m][i] = 8'(i + seed + k);
    return a;
  endfunction
  localparam int unsigned SEED = 7;
  localparam tab_t A = mk(1);
  for (genvar i = 0; i < 5; i++) begin : g
    assign p[i] = 8'(A[0][i]);
  end
endmodule
