typedef union packed { logic [3:0] v; struct packed { logic [1:0] h; logic [1:0] l; } s; } u_t;
module top(input logic [3:0] d, output logic o);
  u_t a [2][3];
  u_t b [1:0];
  assign a[1][2].v = d;
  assign b[0].v = ~d;
  assign o = a[1][2].s.h[1] ^ b[0].s.l[0];
endmodule
