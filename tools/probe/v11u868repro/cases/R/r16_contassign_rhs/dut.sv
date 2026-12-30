package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module top(output logic [7:0] o);
  assign o = $bits(pkg::st_t);
endmodule
