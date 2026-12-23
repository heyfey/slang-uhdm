typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module leaf (input logic [47:0] p, output logic o); assign o = ^p; endmodule
module top #(parameter type T = d_t) (output logic o);
  T [3:0] x;
  assign x = '0;
  leaf u (.p(x), .o(o));
endmodule
