package pk;
  typedef enum logic [1:0] {A, B, C} e_t;
endpackage
module top(output logic [4:0] o);
  typedef struct packed { logic [1:0] x; pk::e_t m; logic y; } s_t;
  localparam s_t P = '{x: 2'd1, m: pk::B, y: 1'b0};
  assign o = P;
endmodule
