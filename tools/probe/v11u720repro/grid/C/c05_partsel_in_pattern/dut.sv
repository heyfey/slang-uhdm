interface port_if (input logic clk);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } w_t;
  logic [7:0] u;
  w_t res;
  assign res = '{hi: u[7:4], lo: u[3:0]};
endinterface
module top (input logic clk, input logic [7:0] a, output logic [7:0] o);
  port_if p0 (.clk(clk));
  assign p0.u = a;
  assign o = p0.res;
endmodule
