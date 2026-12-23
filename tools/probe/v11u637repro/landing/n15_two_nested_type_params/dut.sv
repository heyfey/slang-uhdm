module leaf #(parameter type T = logic, parameter type U = logic) (input T i, input U j, output T o, output U p);
  assign o = i;
  assign p = j;
endmodule
module dut (input logic [3:0] i, input logic [2:0] j, output logic [3:0] o, output logic [2:0] p);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
  typedef struct packed { logic m; logic n; } in2_t;
  typedef struct packed { in2_t c; logic d; } u_t;
  leaf #(.T(s_t), .U(u_t)) u (.i(i), .j(j), .o(o), .p(p));
endmodule
