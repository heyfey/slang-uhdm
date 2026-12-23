interface ifc (input logic clk); logic [3:0] v; modport m(input v); endinterface
module sub(ifc.m p [2], output logic [3:0] o);
  assign o = p[1].v;
endmodule
module top(input logic clk, input logic [3:0] x, output logic [3:0] o);
  ifc a [2] (.clk(clk));
  assign a[1].v = x;
  if (1) begin : g
    sub u (.p(a), .o(o));
  end
endmodule
