module sub;
  logic s;
endmodule

module top;
  logic b;
  for (genvar i = 0; i < 2; i++) begin : g
    logic s;
  end
  initial begin
    b = g[0 + 1].s;
  end
endmodule
