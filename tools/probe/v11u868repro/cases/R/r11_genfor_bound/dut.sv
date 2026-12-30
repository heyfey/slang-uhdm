package pkg; typedef struct packed { logic [3:0] a; logic [1:0] b; } st_t; endpackage
module top(input logic [5:0] i, output logic [5:0] o);
  for (genvar k = 0; k < $bits(pkg::st_t); k++) begin : g
    assign o[k] = i[k];
  end
endmodule
