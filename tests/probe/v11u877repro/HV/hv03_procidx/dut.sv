// verifier 877 attack grid HI: procedural reads and writes of indexed paths
module leaf;
  logic s;
endmodule
module top;
  parameter P = 1;
  for (genvar i = 0; i < 2; i++) begin : g
    logic x;
    for (genvar j = 0; j < 2; j++) begin : h
      logic y;
      leaf u();
    end
  end
  logic r03, r04, r05, r12, r13, r17;
  initial begin
    r03 = g[0 + 1].h[0].u.s;
    r04 = g[P].h[0].u.s;
    r05 = g[P - 1].h[0].u.s;
    r12 = g[0 + 1].h[1].y;
    r13 = g[P].h[1].y;
    r17 = g[P - 1].h[1].u.s;
    g[0 + 1].h[1].y = 1;
    g[P - 1].h[1].u.s = 0;
    $display(g[1 + 0].h[1].y);
  end
endmodule
