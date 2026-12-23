package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
interface ifc; pk::e_t [1:0] v; modport m(output v); endinterface
module leaf(ifc.m p, input logic [1:0] y); assign p.v[1] = pk::e_t'(y); assign p.v[0] = pk::E0; endmodule
module top(input logic [1:0] y, output logic [3:0] z); ifc i(); leaf d(.p(i), .y(y)); assign z = i.v; endmodule
