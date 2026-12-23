package pk;
  typedef enum logic [1:0] {A, B} e_t;
  typedef struct packed { e_t e; logic [3:0] b; } s_t;
endpackage
interface bif #(parameter type T = logic) ();
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = ^inp.u;
endmodule
module dut (output logic o);
  bif #(.T(pk::s_t)) b ();
  c u (.inp(b), .o(o));
endmodule
