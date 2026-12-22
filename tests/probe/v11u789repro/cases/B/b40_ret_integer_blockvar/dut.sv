// verifier 789 grid B (generate-scope call fold sizing): integer return onto a block variable of 16 bits
module m(output logic [31:0] o [2]);
  function automatic integer f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    logic [15:0] w;
    assign w = f(i);
  end
endmodule
