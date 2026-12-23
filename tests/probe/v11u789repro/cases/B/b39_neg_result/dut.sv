// verifier 789 grid B (generate-scope call fold sizing): a negative result
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a - 5;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
