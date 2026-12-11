package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
interface ifc; pk::e_t [1:0] v; endinterface
module leaf(ifc p, output logic [1:0] y); assign y = p.v[1]; endmodule
module top(output logic [3:0] y); ifc i(); leaf d [2] (.p(i), .y(y)); endmodule
