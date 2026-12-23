package pk;
  class node;
    typedef bit e_t[string];
    int n;
    extern function void g();
  endclass
  function void node::g();
    e_t x;
    foreach (x[k]) n++;
  endfunction
endpackage
module m;
  pk::node h;
  initial begin h = new; h.g(); end
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : gg
    m u();
  end
  if (1) begin : gi
    m u();
  end
endmodule
