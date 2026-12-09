package pk;
  typedef logic [1:0] w_t;
  typedef struct packed { logic a; w_t b; } s_t;
endpackage
interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic o);
  bif #(.T(pk::s_t)) b ();
  assign o = b.u.a;
endmodule
