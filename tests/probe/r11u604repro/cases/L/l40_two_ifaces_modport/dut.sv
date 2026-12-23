interface bus_if #(parameter int P = 4) (input logic clk);
  logic [15:0] d;
  modport m (input clk, d);
endinterface
module child (bus_if.m sub, output logic [7:0] o);
  if (sub.P == 4) begin : g
    assign o = sub.d[7:0];
  end else begin : h
    assign o = sub.d[15:8];
  end
endmodule
module top (input logic clk, output logic [7:0] o, o2);
  bus_if #(.P(4)) b (.clk(clk));
  bus_if #(.P(5)) b2 (.clk(clk));
  child c (.sub(b), .o(o));
  child c2 (.sub(b2), .o(o2));
endmodule
