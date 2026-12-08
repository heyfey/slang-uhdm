module top (output logic [7:0] o);
  typedef struct packed { logic [3:0] op; logic [7:0] a; } d_t;
  localparam type T = d_t;
  T [3:0] x;
  assign x = '0;
  assign o = x[0].a;
endmodule
