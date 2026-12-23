// verifier 789 grid B (generate-scope call fold sizing): a bit select of a packed vector port
module m(output logic [1:0] o);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
