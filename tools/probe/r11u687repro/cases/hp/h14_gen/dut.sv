module top(input logic clk, input logic s, input logic j, input logic c, input logic [3:0] d, output logic [15:0] o [3]);
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  for (genvar g = 0; g < 3; g++) begin : gg
    e_t [1:0] w;
    always_comb begin
      w = '0;
      w[s].k[j][c*4 +: 4] = d;
    end
    assign o[g] = w[0].k;
  end
endmodule
