`define IDX 0
module sub;
  logic s;
endmodule

module top;
  logic b;
  for (genvar i = 0; i < 2; i++) begin : g
    sub u ();
  end
  initial begin
    b = g[`IDX + 1].u.s;
  end
endmodule
