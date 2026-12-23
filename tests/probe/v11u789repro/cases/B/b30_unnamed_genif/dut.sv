// verifier 789 grid B (generate-scope call fold sizing): an unnamed generate-if
module m #(parameter bit P = 1) (output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  if (P) begin
    assign o[0] = f(1);
  end
endmodule
