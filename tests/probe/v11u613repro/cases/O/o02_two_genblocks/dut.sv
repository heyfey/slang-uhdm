interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  if (1) begin : g1
    ifc a[2] (.clk(clk));
    ifc b[2] (.clk(clk));
  end
  if (1) begin : g2
    ifc c[2] (.clk(clk));
  end
  ifc t[2] (.clk(clk));
  assign o = g1.a[0].d ^ g2.c[1].d ^ t[0].d;
endmodule
