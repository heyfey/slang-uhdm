interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top #(parameter bit EN = 1) (input logic clk, output logic [7:0] o);
  if (EN) begin
    ifc u[2] (.clk(clk));
  end
  assign o = 8'd0;
endmodule
