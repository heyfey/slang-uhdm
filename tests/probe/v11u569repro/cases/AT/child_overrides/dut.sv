module child #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
module dut (output logic [31:0] o1, output logic [31:0] o2, output logic [31:0] o3);
  child #(.W(3)) u1(.o(o1));
  child #(.W(12)) u2(.o(o2));
  child u3(.o(o3));
endmodule
