typedef struct packed { logic [1:0] a; logic b; } s3_t;
interface t_if;
  s3_t [1:0][1:0] x;
endinterface
module top(input logic [2:0] d, output logic [11:0] o);
  t_if f();
  assign f.x[0] = {d, d};
  assign f.x[1][0] = ~d;
  assign f.x[1][1] = d ^ 3'd5;
  assign o = f.x;
endmodule
