module top(output logic [4:0] o, output logic [4:0] p);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef struct packed { logic [1:0] x; e_t m; logic y; } s_t;
  localparam s_t P = '{x: 2'd1, m: B, y: 1'b0};
  localparam s_t Q = '{x: 2'd2, m: C, y: 1'b1};
  assign o = P;
  assign p = Q;
endmodule
