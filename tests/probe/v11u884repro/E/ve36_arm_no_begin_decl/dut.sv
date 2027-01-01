module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  if (P == 1) logic q;
  if (1) begin logic f; end
endmodule
