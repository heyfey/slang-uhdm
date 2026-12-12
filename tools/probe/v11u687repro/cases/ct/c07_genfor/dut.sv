package p;
  parameter int W = 4;
endpackage
module top import p::*; (input logic s, input logic [3:0] d, output logic [15:0] o [2]);
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  for (genvar g = 0; g < 2; g++) begin : gl
    e_t [1:0] w;
    always_comb begin
      w = '0;
      w[s].k[1][g*W +: W] = d;
    end
    assign o[g] = w[0].k;
  end
endmodule
