module m #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
module dut (output logic [31:0] o1, o2);
  m #(.W(4)) u1 (.o(o1));
  m #(.W(6)) u2 (.o(o2));
endmodule
