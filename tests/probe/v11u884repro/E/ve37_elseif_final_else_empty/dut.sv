module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  if (P == 0) begin logic q; end else if (P == 2) begin logic r; end else begin end
  if (1) begin logic f; end
endmodule
