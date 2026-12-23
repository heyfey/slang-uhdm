// verifier 789 grid B (generate-scope call fold sizing): a concatenation left side
module m(output logic [15:0] a [2], output logic [15:0] b [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign {a[i], b[i]} = f(i);
  end
endmodule
