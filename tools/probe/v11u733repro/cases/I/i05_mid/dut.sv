module ch #(parameter int unsigned NR = 1, parameter int unsigned W = 4, parameter int unsigned SEED = 1)
  (output logic [7:0] o [W]);
  typedef int unsigned tab_t [NR][W];
  function automatic tab_t mk(input int unsigned seed);
    tab_t a;
    for (int unsigned m = 0; m < NR; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = (i * 3 + seed) % W;
    return a;
  endfunction
  localparam tab_t T = mk(SEED);
  for (genvar i = 0; i < W; i++) begin : g
    assign o[i] = T[NR-1][i];
  end
endmodule
module mid (output logic [7:0] o [4]);
  ch u (.o(o));
endmodule
module dut (output logic [7:0] a [4]);
  mid u0 (.o(a));
endmodule
