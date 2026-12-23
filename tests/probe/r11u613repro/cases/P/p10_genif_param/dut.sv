interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top #(parameter int N = 2) (input logic clk, output logic [7:0] o);
  if (N > 1) begin : g
    ifc u[N] (.clk(clk));
    assign o = u[0].d;
  end
endmodule
