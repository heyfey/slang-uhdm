module dut #(parameter int N = 16) (output logic [31:0] o);
  typedef logic [$clog2(N)-1:0] t_t;
  typedef struct packed { struct packed { t_t a; } in; logic c; } s_t;
  s_t x;
  assign o = x;
endmodule
