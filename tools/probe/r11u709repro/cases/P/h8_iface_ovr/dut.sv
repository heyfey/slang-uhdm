interface gi #(parameter int unsigned W = 1, parameter type idx_t = logic [W-1:0]) ();
  typedef struct packed { idx_t idx; logic s; } s_t;
  s_t v;
  idx_t q;
  assign v = '0;
  assign q = '0;
endinterface
module dut (output logic o);
  gi #(.idx_t(logic [1:0])) u ();
  assign o = u.v.s;
endmodule
