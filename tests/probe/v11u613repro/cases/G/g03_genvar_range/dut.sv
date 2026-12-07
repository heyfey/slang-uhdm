interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  for (genvar g = 1; g < 3; g++) begin : b
    ifc x[g:0] (.clk(clk));
  end
  assign o = b[1].x[0].d;
endmodule
