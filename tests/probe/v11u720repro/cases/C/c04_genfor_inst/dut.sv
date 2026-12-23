interface port_if (input logic clk);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } w_t;
  logic [3:0] u, v;
  w_t res;
  assign res = '{hi: u, lo: v};
endinterface
module top (input logic clk, input logic [3:0] a, output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    port_if p (.clk(clk));
    assign p.u = a + i;
    assign p.v = a;
    assign o[i] = p.res;
  end
endmodule
