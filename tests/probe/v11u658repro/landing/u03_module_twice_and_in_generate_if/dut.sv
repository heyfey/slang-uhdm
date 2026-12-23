typedef union packed { logic [3:0] v; struct packed { logic [1:0] h; logic [1:0] l; } s; } u_t;
module ch(input logic [3:0] d, output logic q);
  u_t a [2];
  assign a[1].v = d;
  assign q = a[1].s.l[0];
endmodule
module top(input logic [3:0] d, output logic [2:0] o);
  if (1) begin : g
    ch c (.d(d), .q(o[0]));
  end
  ch c1 (.d(d), .q(o[1]));
  ch c2 (.d(~d), .q(o[2]));
endmodule
