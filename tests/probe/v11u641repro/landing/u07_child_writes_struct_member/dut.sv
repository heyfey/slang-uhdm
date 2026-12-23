interface bif #(parameter type T = logic) ();
  T u;
endinterface
module c (bif inp);
  assign inp.u.a = 1'b1;
  assign inp.u.b = 6'd3;
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  c u (.inp(b));
  assign o = b.u.a;
endmodule
