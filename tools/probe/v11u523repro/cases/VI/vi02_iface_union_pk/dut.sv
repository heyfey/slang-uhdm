typedef union packed { logic [3:0] w; logic [1:0][1:0] h; } u_t;
interface u_if;
  u_t [1:0] x;
endinterface
module top(input logic [3:0] d, output logic [7:0] o);
  u_if f();
  assign f.x[0].w = d;
  assign f.x[1].h[1] = d[1:0];
  assign f.x[1].h[0] = d[3:2];
  assign o = f.x;
endmodule
