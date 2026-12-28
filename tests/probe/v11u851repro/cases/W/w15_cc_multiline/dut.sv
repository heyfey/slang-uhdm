module top (input logic clk, a, b, c);
  int x;
  localparam int P = 2;
  property p;
    int v;
    @(posedge clk) c |-> (a ##1 b,
       v = x)[+];
  endproperty
  assert property (p);
endmodule
