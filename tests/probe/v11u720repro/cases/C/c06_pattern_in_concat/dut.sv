interface port_if (input logic clk);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } w_t;
  logic [3:0] u, v;
  w_t res;
  logic [15:0] wide;
  assign res = '{hi: u, lo: v};
  assign wide = {w_t'('{hi: v, lo: u}), res};
endinterface
module top (input logic clk, input logic [3:0] a, output logic [15:0] o);
  port_if p0 (.clk(clk));
  assign p0.u = a;
  assign p0.v = ~a;
  assign o = p0.wide;
endmodule
