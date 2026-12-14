package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module c #(parameter type T = logic [5:0], parameter T X = 6'h9) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o, p, q);
  c u1 (.o);
  c u2 (.o(p));
  c u3 (.o(q));
endmodule
