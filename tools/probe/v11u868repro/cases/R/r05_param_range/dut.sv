package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module top(output logic [5:0] o);
  parameter logic [$bits(pkg::st_t)-1:0] P = 3;
  assign o = P;
endmodule
