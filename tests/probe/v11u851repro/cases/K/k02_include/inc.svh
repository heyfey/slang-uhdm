  property p;
    @(posedge clk) c |-> first_match(a ##1 b);
  endproperty
