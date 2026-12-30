package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module top(input logic [5:0] i, output logic [5:0] o);
  logic v [$bits(pkg::st_t)-1:0];
  assign v[0] = i[0]; assign o = i;
endmodule
