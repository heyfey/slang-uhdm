typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
typedef struct packed { logic [2:0] k; logic v; } e_t;
module top #(parameter type T = d_t, parameter type U = e_t) (output logic o);
  T [3:0] x;
  U [1:0] y;
  assign x = '0;
  assign y = '1;
endmodule
