module top;
  logic a, clk;
  clocking cb @(posedge clk);
    property p0;
      a;
    endproperty
  endclocking
  property p1;
    @(posedge clk) a;
  endproperty
  a1: assert property (p1);
endmodule
