module top(output logic [4:0] o);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef struct packed { logic [1:0] x; e_t m; logic y; } s_t;
  localparam s_t P = '{default: '0, m: C};
  assign o = P;
endmodule
