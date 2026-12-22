// verifier 789 grid B (generate-scope call fold sizing): an int function wrapped in a cast `int'(f(i))`
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = int'(f(i));
  end
endmodule
