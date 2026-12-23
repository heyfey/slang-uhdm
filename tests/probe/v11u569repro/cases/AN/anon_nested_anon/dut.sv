module dut #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  struct packed { struct packed { t_t a; } in; logic c; } x;
  assign o = x;
endmodule
