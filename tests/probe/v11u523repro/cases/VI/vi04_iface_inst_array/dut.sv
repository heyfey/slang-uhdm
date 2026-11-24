typedef struct packed { logic [1:0] a; logic b; } s3_t;
interface a_if;
  s3_t [1:0] x;
endinterface
module top(input logic [2:0] d, output logic [11:0] o);
  a_if f[2]();
  assign f[0].x = {d, d};
  assign f[1].x[0] = ~d;
  assign f[1].x[1].a = d[1:0];
  assign f[1].x[1].b = 1'b0;
  assign o = {f[0].x, f[1].x};
endmodule
