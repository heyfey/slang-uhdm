typedef struct packed {
  logic [3:0] op;
  struct packed { logic [3:0] p; logic [3:0] q; } a;
} d_t;
module top #(parameter type T = d_t) (output logic [3:0] o);
  T [3:0] x;
  assign x = '0;
  assign o = x[0].a.p;
endmodule
