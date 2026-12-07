interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top #(parameter bit EN = 1) (input logic clk, output logic [7:0] o);
  if (EN) begin : g
    ifc u[1:0] (.clk(clk));
    assign o = u[0].d;
  end
endmodule
