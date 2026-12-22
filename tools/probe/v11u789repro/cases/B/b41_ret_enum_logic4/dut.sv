// verifier 789 grid B (generate-scope call fold sizing): return type an enum of logic [3:0] base
typedef enum logic [3:0] {A, B, C, D} e_t;
module m(output logic [31:0] o [2]);
  function automatic e_t f(int a);
    return e_t'(a + 1);
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
