module top(input logic clk, input logic s, input logic j, input logic i, input logic [3:0] d, output logic [31:0] o);
  typedef struct packed {logic v; logic [1:0][1:0][7:0] k;} e_t;
  e_t [1:0] w;
  always_comb begin
    w = '0;
    w[s].k[j][i][3:0] = d;
  end
  assign o = w[0].k;
endmodule
