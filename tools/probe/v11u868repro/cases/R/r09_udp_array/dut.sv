package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
primitive p(output o, input i); table 0 : 0; 1 : 1; endtable endprimitive
module top(input logic [5:0] i, output logic [5:0] o);
  p g [$bits(pkg::st_t)-1:0] (o, i);
endmodule
