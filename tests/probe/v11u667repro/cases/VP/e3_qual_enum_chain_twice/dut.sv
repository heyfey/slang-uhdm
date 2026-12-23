package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
interface ifc; pk::e_t [1:0] v; modport m(input v); endinterface
module leaf(ifc.m p, output logic [1:0] y); assign y = p.v[1]; endmodule
module mid(ifc.m q, output logic [1:0] y); leaf d(.p(q), .y(y)); endmodule
module top(output logic [1:0] y, output logic [1:0] z); ifc i(); ifc j(); mid m0(.q(i), .y(y)); mid m1(.q(j), .y(z)); endmodule
