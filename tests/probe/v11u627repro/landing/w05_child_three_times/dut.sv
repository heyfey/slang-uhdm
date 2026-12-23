typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module leaf #(parameter type T = d_t) (output logic o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0].op[0];
endmodule
module top (output logic [2:0] o);
  leaf u (.o(o[0]));
  leaf v (.o(o[1]));
  leaf w (.o(o[2]));
endmodule
