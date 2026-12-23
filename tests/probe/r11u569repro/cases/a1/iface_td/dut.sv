interface bus #(parameter int W = 8);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
endinterface
module dut (output logic [31:0] o);
  bus #(.W(4)) b();
  assign o = b.x;
endmodule
