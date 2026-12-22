// verifier 789 grid U (generate-scope valued actuals, selecting body): a system function of the genvar
module m #(parameter int Q = 4) (output logic [31:0] o [2]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f($clog2(i + 2));
  end
endmodule
