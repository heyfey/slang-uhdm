interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    if (i == 1) begin : h
      ifc x[2] (.clk(clk));
    end
  end
  assign o = g[1].h.x[0].d;
endmodule
