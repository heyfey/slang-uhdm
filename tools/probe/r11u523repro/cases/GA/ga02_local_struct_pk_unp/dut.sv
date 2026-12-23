module top(input logic [1:0] v, output logic [11:0] o);
  typedef struct packed { logic [1:0] x; logic y; } s_t;
  s_t [1:0] a [2];
  assign a[0] = {v, 1'b1, v, 1'b0};
  assign a[1] = {v, 1'b0, v, 1'b1};
  assign o = {a[1], a[0]};
endmodule
