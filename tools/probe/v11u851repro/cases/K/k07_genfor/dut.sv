module top (input logic clk, a, b, c);
  for (genvar g = 0; g < 3; g++) begin : gg
    property p;
      @(posedge clk) c |-> first_match(a ##1 b);
    endproperty
    assert property (p);
  end
endmodule
