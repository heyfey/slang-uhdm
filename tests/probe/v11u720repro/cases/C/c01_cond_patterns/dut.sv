interface port_if (input logic clk);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } w_t;
  logic sel;
  logic [3:0] u, v;
  w_t res;
  assign res = sel ? '{hi: u, lo: v} : '{hi: v, lo: u};
endinterface
module top (input logic clk, input logic [3:0] a, output logic [7:0] o);
  port_if p0 (.clk(clk));
  assign p0.u = a;
  assign p0.v = ~a;
  assign p0.sel = a[0];
  assign o = p0.res;
endmodule
