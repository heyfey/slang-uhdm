package pk;
  class node;
    typedef bit e_t[string];
    int n;
    function new();
      e_t x;
      int cnt;
      foreach (x[k]) cnt++;
      n = cnt;
    endfunction
  endclass
endpackage
module top;
  pk::node h; initial h = new;
endmodule
