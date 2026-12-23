interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  ifc x[2] (.clk(clk));
  if (1) begin : g
    ifc x[3] (.clk(clk));
  end
  assign o = x[0].d ^ g.x[2].d;
endmodule
