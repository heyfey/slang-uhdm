module child #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { struct packed { t_t a; } in; logic c; } s_t;
  s_t x;
  assign o = x;
endmodule
module dut (output logic [31:0] o1, o2);
  child #(.W(3)) u1(.o(o1));
  child #(.W(5)) u2(.o(o2));
endmodule
