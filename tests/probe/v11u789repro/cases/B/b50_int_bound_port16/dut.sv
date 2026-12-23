// verifier 789 grid B (generate-scope call fold sizing): int return onto the module's 16-bit port (bound), pair of b44
module m(output logic [15:0] q);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 1; i++) begin : g
    assign q = f(i);
  end
endmodule
