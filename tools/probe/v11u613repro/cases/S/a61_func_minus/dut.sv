interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module top (input logic clk, output logic [7:0] o);
  function automatic int f(int a); return a+1; endfunction
  ifc x[f(2)-1] (.clk(clk));
  assign o = x[0].d;
endmodule
