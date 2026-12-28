interface ifc (input logic clk, a, b, c);
  property p;
    @(posedge clk) c |-> weak(a ##1 b);
  endproperty
  assert property (p);
endinterface
module top (input logic clk, a, b, c);
  ifc u (.clk(clk), .a(a), .b(b), .c(c));
endmodule
