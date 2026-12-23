// verifier 789 grid B (generate-scope call fold sizing): a generate-if nested in a generate-for
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    if (i > 0) begin : h
      assign o[i] = f(i);
    end else begin : k
      assign o[i] = f(7);
    end
  end
endmodule
