typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module c #(parameter type T = d_t) (output logic [7:0] o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0].a;
endmodule
module top (output logic [7:0] o);
  if (1) begin : g
    c u (.o(o));
  end
endmodule
