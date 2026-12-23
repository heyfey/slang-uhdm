// verifier 789 grid U (generate-scope valued actuals, selecting body): a compound that wraps an int, genvar actual (no select)
module m #(parameter int Q = 4) (output logic [31:0] o [2]);
  function automatic int f(int a);
    int nn; nn = 2147483647; nn += a + 1; return nn;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
