interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top #(parameter int N = 2) (input logic clk, output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    ifc x[N+i] (.clk(clk));
  end
  assign o = g[0].x[0].d;
endmodule
