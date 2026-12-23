// verifier 789 grid B (generate-scope call fold sizing): element select of a module variable
module m(output logic [31:0] q);
  function automatic int f(int a);
    return a + 1;
  endfunction
  logic [31:0] mv [2];
  assign q = mv[0];
  for (genvar i = 0; i < 2; i++) begin : g
    assign mv[i] = f(i);
  end
endmodule
