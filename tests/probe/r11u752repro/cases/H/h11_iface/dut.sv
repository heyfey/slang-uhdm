interface ifc;
  logic [63:0] arr [0:7];
endinterface
module top(input logic clk, output logic [31:0] o);
  ifc ifi();
  assign o = ifi.arr[3][31:0];
endmodule
