module child #(parameter int W = 8) (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  sub #(.T(s_t)) u(.q(x));
  assign o = x;
endmodule
module sub #(parameter type T = logic) (output T q);
  assign q = '0;
endmodule
module dut (output logic [31:0] o);
  child #(.W(4)) c(.o(o));
endmodule
