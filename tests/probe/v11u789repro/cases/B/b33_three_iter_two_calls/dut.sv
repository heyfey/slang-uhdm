// verifier 789 grid B (generate-scope call fold sizing): three iterations, two calls of the function in the block
module m(output logic [31:0] o [3], output logic [31:0] p [3]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(i);
    assign p[i] = f(2);
  end
endmodule
