module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  if (P == 1) begin logic q; end
  if (1) begin : nm logic f; end
endmodule
