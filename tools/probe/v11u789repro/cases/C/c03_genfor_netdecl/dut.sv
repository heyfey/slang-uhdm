// verifier 789, y02 split: a net declaration assignment of the generate block folding a call of the genvar
module m (output logic [31:0] o [4], output logic [7:0] q);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    wire [15:0] w = f(i);
  end
endmodule
