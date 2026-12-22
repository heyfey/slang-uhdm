// verifier 789 grid B (generate-scope call fold sizing): a module parameter of a based value as actual onto the module's port (bound)
module m #(parameter int Q = 'd3) (output logic [31:0] q);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 1; i++) begin : g
    assign q = f(Q);
  end
endmodule
