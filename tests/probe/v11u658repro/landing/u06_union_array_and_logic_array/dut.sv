typedef union packed { logic [3:0] v; struct packed { logic [1:0] h; logic [1:0] l; } s; } u_t;
module top(input logic [3:0] d, output logic o);
  u_t a [2];
  logic [3:0] l [2];
  u_t single;
  assign a[0].v = d;
  assign l[1] = ~d;
  assign single.v = d;
  assign o = a[0].s.h[0] ^ l[1][0] ^ single.s.l[0];
endmodule
