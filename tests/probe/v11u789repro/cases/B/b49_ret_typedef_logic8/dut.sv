// verifier 789 grid B (generate-scope call fold sizing): return type a typedef of logic [7:0]
typedef logic [7:0] t_t;
module m(output logic [31:0] o [2]);
  function automatic t_t f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
