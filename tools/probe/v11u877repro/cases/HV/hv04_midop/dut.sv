module leaf;
  logic s;
endmodule
module other;
  logic q1;
  assign q1 = top.g[0 + 1].h[1].y;
endmodule
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h
      logic y;
    end
  end
  other o();
endmodule
