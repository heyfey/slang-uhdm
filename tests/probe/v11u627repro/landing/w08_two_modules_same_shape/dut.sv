typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module a #(parameter type T = d_t) (output logic o);
  T [3:0] x;
  assign x = '0;
endmodule
module top #(parameter type T = d_t) (output logic o);
  T [3:0] x;
  assign x = '1;
  a u (.o(o));
endmodule
