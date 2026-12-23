package pk;
  typedef enum logic [1:0] { A, B } e_t;
  typedef struct packed { logic a; e_t b; } s_t;
endpackage
interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic o);
  bif #(.T(pk::s_t)) b ();
  assign o = b.u.a;
endmodule
