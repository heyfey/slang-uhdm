typedef union packed { logic [3:0] w; struct packed { logic [1:0] h, l; } p; } u_t;
module top(input logic [3:0] d, output logic [7:0] o);
  u_t [1:0] z [2];
  assign z[0][0].w = d;
  assign z[0][1].p.h = d[1:0];
  assign z[0][1].p.l = d[3:2];
  assign z[1] = z[0];
  assign o = z[1];
endmodule
