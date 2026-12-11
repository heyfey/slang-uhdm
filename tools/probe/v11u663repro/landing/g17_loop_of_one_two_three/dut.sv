module top #(parameter logic [2:0] P = 3'b101)(output logic a, output logic [1:0] b, output logic [2:0] c);
  for (genvar i = 0; i < 1; i++) begin : g1
    assign a = P[i];
  end
  for (genvar i = 0; i < 2; i++) begin : g2
    assign b[i] = P[i];
  end
  for (genvar i = 0; i < 3; i++) begin : g3
    assign c[i] = P[i];
  end
endmodule
