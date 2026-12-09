interface bif #(parameter type T = logic) (input T u);
endinterface
module c (bif inp, output logic o);
  assign o = ^inp.u;
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  s_t x;
  assign x = '0;
  bif #(.T(s_t)) b (.u(x));
  c u (.inp(b), .o(o));
endmodule
