// verifier 789 grid U (generate-scope valued actuals, selecting body): a module instantiated in a generate-for, its parameter of the genvar as actual inside its own generate-if
module sub #(parameter int K = 0) (output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  if (1) begin : h
    assign o = f(K);
  end
endmodule
module m (output logic [31:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    sub #(.K(i + 2)) s (.o(o[i]));
  end
endmodule
