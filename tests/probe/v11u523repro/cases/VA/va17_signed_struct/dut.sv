typedef struct packed signed { logic [1:0] a; logic [1:0] b; } ss_t;
module top(input logic [3:0] d, output logic [7:0] o);
  ss_t [1:0] r [2];
  assign r[0] = {d, ~d};
  assign r[1][0] = d;
  assign r[1][1].a = d[1:0];
  assign r[1][1].b = d[3:2];
  assign o = r[0] + r[1];
endmodule
