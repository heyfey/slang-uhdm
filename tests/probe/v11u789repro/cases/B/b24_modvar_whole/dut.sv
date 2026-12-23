// verifier 789 grid B (generate-scope call fold sizing): a whole module variable of 16 bits (generate-if)
module m #(parameter bit P = 1) (output logic [15:0] q);
  function automatic int f(int a);
    return a + 1;
  endfunction
  logic [15:0] mv;
  assign q = mv;
  if (P) begin : g
    assign mv = f(3);
  end
endmodule
