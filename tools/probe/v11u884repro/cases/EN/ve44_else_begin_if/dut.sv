module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  if (P == 0) begin logic q; end else begin if (1) begin end end
  if (1) begin logic f; end
endmodule
