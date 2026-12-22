// verifier 789 grid B (generate-scope call fold sizing): module-level continuous assignment of the call of a based module parameter (another site)
module m #(parameter int Q = 'd3) (output logic [31:0] q);
  function automatic int f(int a);
    return a + 1;
  endfunction
  assign q = f(Q);
endmodule
