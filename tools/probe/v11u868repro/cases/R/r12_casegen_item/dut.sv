package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module top(input logic [5:0] i, output logic [5:0] o);
  case (6) $bits(pkg::st_t): begin : g assign o = i; end default: begin : h assign o = 0; end endcase
endmodule
