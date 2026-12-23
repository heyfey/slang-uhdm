// verifier 789 grid B (generate-scope call fold sizing): logic [7:0] return onto the module's 16-bit port (bound)
module m(output logic [15:0] q);
  function automatic logic [7:0] f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 1; i++) begin : g
    assign q = f(i);
  end
endmodule
