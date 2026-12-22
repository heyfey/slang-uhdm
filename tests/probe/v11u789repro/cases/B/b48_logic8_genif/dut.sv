// verifier 789 grid B (generate-scope call fold sizing): logic [7:0] return in a generate-if onto an element select
module m #(parameter bit P = 1) (output logic [31:0] o [2]);
  function automatic logic [7:0] f(int a);
    return a + 1;
  endfunction
  if (P) begin : g
    assign o[0] = f(1);
  end
endmodule
