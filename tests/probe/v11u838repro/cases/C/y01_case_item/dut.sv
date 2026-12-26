module top(input enum logic [1:0] {A, B, C} p, output logic o);
  always_comb case (p) A: o = 1; B: o = 0; default: o = 0; endcase
endmodule
