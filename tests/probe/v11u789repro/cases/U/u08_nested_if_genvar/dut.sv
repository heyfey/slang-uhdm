// verifier 789 grid U (generate-scope valued actuals, selecting body): the genvar of an enclosing generate-for inside a generate-if
module m (output logic [31:0] o [2]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    if (i >= 0) begin : h
      assign o[i] = f(i + 2);
    end
  end
endmodule
