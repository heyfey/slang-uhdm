// § defPortLowConnRepNet580 — the generate-held instance two blocks deep, the direct one after
module leaf(input logic a, output logic b);
  assign b = ~a;
endmodule
module top(input logic [1:0] x, output logic [1:0] y, output logic z);
  for (genvar h = 0; h < 2; h++) begin : gh
    if (1) begin : gi
      leaf u(.a(x[h]), .b(y[h]));
    end
  end
  leaf u2(.a(x[0]), .b(z));
endmodule
