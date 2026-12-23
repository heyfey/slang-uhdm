module top(output logic [4:0] o);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef struct packed { e_t m; logic y; e_t n; } s_t;
  localparam s_t P = '{m: C, y: 1'b0, n: B};
  assign o = P;
endmodule
