module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef struct packed { logic [W-1:0] a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
