module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  generate begin : nb if (P == 1) begin end end endgenerate
  if (1) begin logic f; end
endmodule
