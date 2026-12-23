// verifier 789 grid B (generate-scope call fold sizing): a part-select of a vector port
module m(output logic [63:0] o);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i*32 +: 32] = f(i);
  end
endmodule
