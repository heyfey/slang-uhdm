interface port_if (input logic clk);
  logic [3:0] u, v;
  logic [3:0] arr [2];
  assign arr = '{0: u, 1: v};
endinterface
module top (input logic clk, input logic [3:0] a, output logic [3:0] o);
  port_if p0 (.clk(clk));
  assign p0.u = a;
  assign p0.v = ~a;
  assign o = p0.arr[1];
endmodule
