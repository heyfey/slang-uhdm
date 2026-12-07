interface ifc (input logic clk); logic v; endinterface
module dut (input logic clk); ifc a[2](.clk(clk)); endmodule
