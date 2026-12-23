package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
interface ifc; pk::e_t v; modport m(input v); endinterface
module leaf(ifc.m p, output logic [1:0] y); assign y = p.v; endmodule
module top(output logic [1:0] y); ifc i(); leaf d(.p(i), .y(y)); endmodule
