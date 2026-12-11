package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  typedef union packed { logic [2:0] x; logic [2:0] y; } u_t;
  typedef s_t [1:0] sa_t;
endpackage
interface ifc; import pk::*;  s_t [1:0] v; modport m(input v); endinterface
module leaf(ifc.m p, output logic [2:0] y); assign y = p.v[1]; endmodule
module top(output logic [2:0] y [3]); ifc i [3] (); for (genvar k = 0; k < 3; k++) begin : g leaf d(.p(i[k]), .y(y[k])); end endmodule
