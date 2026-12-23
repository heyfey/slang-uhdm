package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module c #(parameter type T = logic [3:0], parameter T X = 4'h5) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic o, p);
  c #(.X(4'h7)) u1 (.o);
  c #(.X(4'h3)) u2 (.o(p));
endmodule
