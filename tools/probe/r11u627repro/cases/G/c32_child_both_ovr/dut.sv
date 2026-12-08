typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
typedef struct packed {
  logic [7:0] a;
  logic [7:0] b;
} e_t;
module c #(parameter type T = logic) (output logic [7:0] o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0].a;
endmodule
module top (output logic [7:0] o1, output logic [7:0] o2);
  c #(.T(e_t)) u1 (.o(o1));
  c #(.T(d_t)) u2 (.o(o2));
endmodule
