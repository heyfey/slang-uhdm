// landing 884 z03: arrays of module and interface instances written with a size, a range and a parameter
interface ifc (input clk); logic v; endinterface
module leaf (input i, output o); assign o = i; endmodule
module dut #(parameter N = 3) (input clk, input [N-1:0] d, output [N-1:0] q, output [1:0] r, output [3:0] s);
  ifc ia [N] (.clk(clk));
  ifc ib [1:0] (.clk(clk));
  leaf la [N] (.i(d), .o(q));
  leaf lb [1:0] (.i(d[1:0]), .o(r));
  leaf lc [0:3] (.i({4{d[0]}}), .o(s));
endmodule
