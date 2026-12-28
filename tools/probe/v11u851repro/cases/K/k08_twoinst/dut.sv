module sub (input logic clk, a, b, c);
  property p;
    @(posedge clk) c |-> first_match(a ##1 b);
  endproperty
  assert property (p);
endmodule
module top (input logic clk, a, b, c);
  sub u1 (.clk(clk), .a(a), .b(b), .c(c));
  sub u2 (.clk(clk), .a(b), .b(a), .c(c));
endmodule
