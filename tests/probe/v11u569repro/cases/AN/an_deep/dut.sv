module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { struct packed { struct packed { t_t a; } m; logic d; } in; logic c; } s_t;
  s_t x;
  assign o = x;
endmodule
