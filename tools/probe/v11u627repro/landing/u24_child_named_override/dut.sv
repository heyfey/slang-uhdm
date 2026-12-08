typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
typedef struct packed { logic [2:0] k; logic v; } e_t;
module leaf #(parameter type T = d_t) (output logic o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0][0];
endmodule
module top (output logic o);
  leaf #(.T(e_t)) u (.o(o));
endmodule
