module top(input logic clk, input logic s, input logic j, input logic c, input logic [3:0] d, output logic [15:0] o);
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  always_comb begin
    e_t [1:0] w;
    w = '0;
    w[s].k[j][c*4 +: 4] = d;
    o = w[0].k;
  end
endmodule
