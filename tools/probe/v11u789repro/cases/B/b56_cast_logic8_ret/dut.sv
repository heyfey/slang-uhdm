// verifier 789 grid B (generate-scope call fold sizing): a logic [7:0] function wrapped in a cast
module m(output logic [31:0] o [2]);
  function automatic logic [7:0] f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = 32'(f(i));
  end
endmodule
