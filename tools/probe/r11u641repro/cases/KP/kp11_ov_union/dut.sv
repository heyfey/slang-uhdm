package pk;
  typedef enum logic [1:0] { A, B } e_t;
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  typedef struct packed { logic a; e_t b; } se_t;
endpackage
interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic o);
  typedef union packed { logic [6:0] a; logic [6:0] b; } un_t;
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(un_t)) b ();
  assign o = ^b.u;
endmodule
