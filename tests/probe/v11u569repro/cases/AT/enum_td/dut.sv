module dut #(parameter int W = 3) (output logic [31:0] o);
  typedef enum logic [W-1:0] {A, B, C} e_t;
  typedef struct packed { e_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
