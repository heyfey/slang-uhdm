module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  generate if (P == 1) begin end endgenerate
  if (1) begin logic f; end
endmodule
