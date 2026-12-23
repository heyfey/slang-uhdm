module ch #(parameter int unsigned NR = 2, parameter int unsigned W = 3)
  (output logic [7:0] o [3]);
  typedef int unsigned tab_t [NR][W];
  function automatic tab_t mk(input int unsigned seed);
    tab_t a;
    for (int unsigned m = 0; m < NR; m++)
      for (int unsigned i = 0; i < W; i++) a[m][i] = (i * 3 + seed) % W;
    return a;
  endfunction
  localparam tab_t T = mk(1);
  assign o[0] = T[1][2];
endmodule
module dut (output logic [7:0] a [3], output logic [7:0] b [3]);
  ch u0 (.o(a));
  ch u1 (.o(b));
endmodule
