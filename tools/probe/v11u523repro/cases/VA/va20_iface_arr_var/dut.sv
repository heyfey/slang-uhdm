typedef struct packed { logic [1:0] a; logic b; } s3_t;
interface bus_if;
  s3_t [1:0] m [2];
endinterface
module top(input logic [2:0] d, output logic [5:0] o);
  bus_if b();
  assign b.m[0] = {d, d};
  assign b.m[1] = {~d, d};
  assign o = b.m[d[0]];
endmodule
