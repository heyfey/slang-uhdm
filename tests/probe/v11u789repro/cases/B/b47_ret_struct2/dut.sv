// verifier 789 grid B (generate-scope call fold sizing): return type a two-state packed struct
typedef struct packed { bit [3:0] x; bit [3:0] y; } s_t;
module m(output logic [31:0] o [2]);
  function automatic s_t f(int a);
    return s_t'(a + 1);
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
