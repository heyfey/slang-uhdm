typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module leaf #(parameter type T = d_t) (output logic o);
  T [3:0] x;
  assign x = '1;
  assign o = x[0].op[0];
endmodule
module top (output logic o, output logic p);
  leaf u (.o(o));
  leaf v (.o(p));
endmodule
