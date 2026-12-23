program prg #(parameter int W = 8);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
endprogram
module dut (output logic [31:0] o);
  prg #(.W(5)) u();
  assign o = 0;
endmodule
