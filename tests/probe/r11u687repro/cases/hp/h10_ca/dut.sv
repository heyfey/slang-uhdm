module top(input logic clk, input logic s, input logic j, input logic c, input logic [3:0] d, output logic [15:0] o);
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  e_t [1:0] w;
  assign w[1].k[0][3:0] = d;
  assign o = w[1].k;
endmodule
