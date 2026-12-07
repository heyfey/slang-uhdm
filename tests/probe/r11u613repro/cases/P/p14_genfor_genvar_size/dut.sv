interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top #(parameter int N = 2) (input logic clk, output logic [7:0] o);
  for (genvar g = 0; g < 2; g++) begin : gl
    ifc u[N+g] (.clk(clk));
  end
  assign o = gl[1].u[2].d;
endmodule
