module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef enum t_t {A, B} e_t;
  typedef struct packed { e_t e; t_t a; } s_t;
  s_t x;
  assign o = x;
endmodule
