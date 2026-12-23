// verifier 789 grid U (generate-scope valued actuals, selecting body): two formals, the genvar selected and a literal
module m (output logic [31:0] o [2]);
  function automatic int f(bit [63:0] a, int b);
    int nn; nn = b; nn += ((a[0] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i, 5);
  end
endmodule
