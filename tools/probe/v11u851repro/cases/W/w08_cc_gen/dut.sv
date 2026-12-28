module top (input logic clk, a, b, c);
  int x;
  localparam int P = 2;
  for (genvar g = 0; g < 2; g++) begin : gg
    property p;
      @(posedge clk) c |-> (a ##1 b)[*2];
    endproperty
    assert property (p);
  end
endmodule
