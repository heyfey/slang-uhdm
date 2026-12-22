// verifier 789 grid B (generate-scope call fold sizing): return type logic signed [31:0], element select of the port
module m(output logic [31:0] o [2]);
  function automatic logic signed [31:0] f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
