package pk;
  typedef enum logic [1:0] { A, B } e_t;
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  typedef struct packed { logic a; e_t b; } se_t;
endpackage
interface bif #(parameter type T = struct packed { logic a; }) ();
  T u;
endinterface
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  assign o = ^b.u;
endmodule
