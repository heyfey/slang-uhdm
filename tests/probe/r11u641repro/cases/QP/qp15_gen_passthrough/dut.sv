interface bif #(parameter type T = logic) ();
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = ^inp.u;
endmodule
module mid (bif inp, output logic o);
  if (1) begin : g
    c u (.inp(inp), .o(o));
  end
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  mid m (.inp(b), .o(o));
endmodule
