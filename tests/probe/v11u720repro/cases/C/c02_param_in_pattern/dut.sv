interface port_if #(parameter logic [3:0] K = 4'd5) (input logic clk);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } w_t;
  logic [3:0] u;
  w_t res;
  assign res = '{hi: K, lo: u};
endinterface
module top (input logic clk, input logic [3:0] a, output logic [7:0] o);
  port_if p0 (.clk(clk));
  assign p0.u = a;
  assign o = p0.res;
endmodule
