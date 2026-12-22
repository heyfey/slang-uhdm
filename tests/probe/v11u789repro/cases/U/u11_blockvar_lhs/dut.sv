// verifier 789 grid U (generate-scope valued actuals, selecting body): onto a variable of the block
module m #(parameter int Q = 4) (output logic [31:0] o [2]);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    logic [7:0] w;
    assign w = f(i);
  end
endmodule
