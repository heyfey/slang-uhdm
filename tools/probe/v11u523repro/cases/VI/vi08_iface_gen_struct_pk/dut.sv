typedef struct packed { logic [1:0] a; logic b; } s3_t;
interface g_if;
  if (1) begin : g
    s3_t [1:0] x;
  end
  s3_t [1:0] y;
  assign y = g.x;
endinterface
module top(input logic [2:0] d, output logic [5:0] o);
  g_if f();
  assign f.g.x = {d, d};
  assign o = f.y;
endmodule
