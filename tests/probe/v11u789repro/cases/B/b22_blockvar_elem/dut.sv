// verifier 789 grid B (generate-scope call fold sizing): element select of a block variable array
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    logic [31:0] bv [1];
    assign bv[0] = f(i);
  end
endmodule
