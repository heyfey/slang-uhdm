// verifier 789 grid B (generate-scope call fold sizing): a module parameter with an unsized decimal value as the actual
module m #(parameter int Q = 3) (output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(Q);
  end
endmodule
