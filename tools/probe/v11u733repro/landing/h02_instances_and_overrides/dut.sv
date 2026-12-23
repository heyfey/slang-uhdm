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
    assign o[i] = 8'(T[NR-1][i]);
  end
endmodule
module mid (output logic [7:0] o [4]);
  ch u (.o(o));
endmodule
module dut (output logic [7:0] a [4], output logic [7:0] b [4], output logic [7:0] c [6],
            output logic [7:0] d [4], output logic [7:0] e [4], output logic [7:0] f [3]);
  ch u0 (.o(a));
  ch u1 (.o(b));
  ch #(.NR(2), .W(6)) u2 (.o(c));
  ch #(.SEED(9)) u3 (.o(d));
  mid u4 (.o(e));
  if (1) begin : gb
    ch #(.W(3)) u5 (.o(f));
  end
endmodule
