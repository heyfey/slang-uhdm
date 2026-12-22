// verifier 789 grid B (generate-scope call fold sizing): logic signed [7:0] return of a negative value
module m(output logic [31:0] o [2]);
  function automatic logic signed [7:0] f(int a);
    return a - 5;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
