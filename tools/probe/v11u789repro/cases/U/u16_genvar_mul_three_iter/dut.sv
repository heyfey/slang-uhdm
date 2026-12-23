// verifier 789 grid U (generate-scope valued actuals, selecting body): i * 3 over three iterations
module m (output logic [31:0] o [3]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(i * 3);
  end
endmodule
