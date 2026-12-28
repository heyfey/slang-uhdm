package pk;
  property pp(x, y, z);
    x |-> first_match(y ##1 z);
  endproperty
endpackage
module top (input logic clk, a, b, c);
  assert property (@(posedge clk) pk::pp(c, a, b));
endmodule
