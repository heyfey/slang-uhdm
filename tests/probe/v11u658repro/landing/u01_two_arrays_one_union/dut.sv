typedef union packed { logic [3:0] v; struct packed { logic [1:0] h; logic [1:0] l; } s; } u_t;
module top(input logic [3:0] d, output logic o);
  u_t a [2];
  u_t b [3];
  assign a[0].v = d;
  assign b[2].v = ~d;
  assign o = a[0].s.h[0] ^ b[2].s.l[1];
endmodule
