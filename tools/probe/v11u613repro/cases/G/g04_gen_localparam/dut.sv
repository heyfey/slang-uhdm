interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  if (1) begin : b
    localparam int L = 2;
    ifc x[L] (.clk(clk));
  end
  assign o = b.x[0].d;
endmodule
