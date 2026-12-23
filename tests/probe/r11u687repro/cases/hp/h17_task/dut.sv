module top(input logic clk, input logic s, input logic j, input logic c, input logic [3:0] d, output logic [15:0] o);
  typedef struct packed {logic v; logic [1:0][7:0] k;} e_t;
  e_t [1:0] w;
  task automatic t();
    w[s].k[j][3:0] = d;
  endtask
  always_comb begin
    w = '0;
    t();
  end
  assign o = w[0].k;
endmodule
