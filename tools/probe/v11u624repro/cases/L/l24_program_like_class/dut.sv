module top(output logic [4:0] o);
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef struct packed { e_t m; logic [2:0] y; } s_t;
  localparam s_t P [2] = '{'{m: A, y: 3'd1}, '{m: C, y: 3'd2}};
  assign o = P[1];
endmodule
