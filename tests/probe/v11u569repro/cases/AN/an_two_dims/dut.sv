module dut #(parameter int A = 2, parameter int B = 3) (output logic [31:0] o);
  typedef logic [A-1:0][B-1:0] t_t;
  typedef struct packed { struct packed { t_t a; logic b; } in; logic c; } s_t;
  s_t x;
  assign o = x;
endmodule
