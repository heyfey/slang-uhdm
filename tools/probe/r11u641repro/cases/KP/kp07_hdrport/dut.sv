package pk;
  typedef enum logic [1:0] { A, B } e_t;
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  typedef struct packed { logic a; e_t b; } se_t;
endpackage
interface bif #(parameter type T = logic) (input T u);
endinterface
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  s_t x;
  assign x = '0;
  bif #(.T(s_t)) b (.u(x));
  assign o = ^b.u;
endmodule
