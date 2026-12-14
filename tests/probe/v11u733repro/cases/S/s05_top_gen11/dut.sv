module dut #(parameter int unsigned NR = 2, parameter int unsigned W = 3)
  (output logic [7:0] o [11]);
  typedef int unsigned tab_t [NR][W];
  function automatic tab_t mk(input int unsigned seed);
    tab_t a;
    for (int unsigned m = 0; m < NR; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = (i * 3 + seed) % W;
    return a;
  endfunction
  localparam tab_t T = mk(1);
  for (genvar i = 0; i < 11; i++) begin : g
    assign o[i] = T[1][i % 3];
  end
endmodule
