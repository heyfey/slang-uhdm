module top(output logic [4:0] o);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef struct packed { logic [1:0] x; e_t m; logic y; } s_t;
  localparam s_t P = '{x: 2'd1, m: B, y: 1'b0};
  function automatic s_t f(input s_t a); return a; endfunction
  assign o = f(P);
endmodule
