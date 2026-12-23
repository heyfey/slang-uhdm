typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module leaf #(parameter type T = d_t) (input T [3:0] p, output logic o);
  assign o = p[0].op[0];
endmodule
module top (input logic [47:0] i, output logic [1:0] o);
  leaf u (.p(i), .o(o[0]));
  leaf v (.p(i), .o(o[1]));
endmodule
