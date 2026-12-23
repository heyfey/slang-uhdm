typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module c #(parameter type T = d_t) (input T [3:0] x, output logic [7:0] o);
  assign o = x[0].a;
endmodule
module top (input d_t [3:0] i, output logic [7:0] o);
  c u (.x(i), .o(o));
endmodule
