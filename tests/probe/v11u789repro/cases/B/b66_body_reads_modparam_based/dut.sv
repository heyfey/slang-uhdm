// verifier 789 grid B (generate-scope call fold sizing): b62 with the module parameter declared by a based literal
module m #(parameter int W = 'd1) (output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + W;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
