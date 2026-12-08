module top(output logic [5:0] o);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef struct packed { e_t m; logic y; } i_t;
  typedef struct packed { logic [2:0] x; i_t in; } s_t;
  localparam s_t P = '{x: 3'd1, in: '{m: B, y: 1'b1}};
  assign o = P;
endmodule
