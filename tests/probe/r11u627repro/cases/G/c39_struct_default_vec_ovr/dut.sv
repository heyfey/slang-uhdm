typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module c #(parameter type T = d_t) (output logic [7:0] o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0];
endmodule
module top (output logic [7:0] o);
  c #(.T(logic [7:0])) u (.o(o));
endmodule
