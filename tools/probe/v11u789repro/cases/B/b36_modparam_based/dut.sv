// verifier 789 grid B (generate-scope call fold sizing): a module parameter with a based value as the actual
module m #(parameter int Q = 'd3) (output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(Q);
  end
endmodule
