module top(input logic clk, input logic [3:0] d);
  property p(logic [3:0] x);
    @(posedge clk) int'(x) < 9;
  endproperty
  property q(bit x);
    @(posedge clk) (logic'(x));
  endproperty
  a1: assert property (p(d));
  a2: assert property (q(d[0]));
endmodule
