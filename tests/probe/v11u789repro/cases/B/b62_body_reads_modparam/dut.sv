// verifier 789 grid B (generate-scope call fold sizing): b12 whose body reads an unsized module parameter
module m #(parameter int W = 1) (output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + W;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
