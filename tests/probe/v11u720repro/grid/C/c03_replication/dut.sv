interface port_if (input logic clk);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } w_t;
  logic [3:0] u;
  w_t res;
  assign res = '{2{u}};
endinterface
module top (input logic clk, input logic [3:0] a, output logic [7:0] o);
  port_if p0 (.clk(clk));
  assign p0.u = a;
  assign o = p0.res;
endmodule
