interface ifc (input logic clk);
  logic [7:0] d;
  modport mp (input clk, output d);
endinterface
module l2 (ifc p, output logic [7:0] o);
  assign o = p.d;
endmodule
module l1 (ifc p, output logic [7:0] o);
  l2 k (.p(p), .o(o));
endmodule
module top (input logic clk, output logic [7:0] o);
  ifc a[3] (.clk(clk));
  l1 j (.p(a[2]), .o(o));
endmodule
