module dut #(parameter int A = 2, parameter int B = 4) (output logic [31:0] o);
  typedef logic [A-1:0][B-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
