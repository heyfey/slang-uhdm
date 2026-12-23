// verifier 789 grid B (generate-scope call fold sizing): a logic [7:0] function of a value above 15 onto a block variable of 4 bits
module m(output logic [31:0] o [2]);
  function automatic logic [7:0] f(int a);
    return a + 8'hab;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    logic [3:0] w;
    assign w = f(i);
  end
endmodule
