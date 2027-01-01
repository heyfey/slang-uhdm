module top #(parameter P = 2) (input logic a, output logic b);
  logic c;
  if (P == 1) begin assign c = a; end
  else if (P == 2) begin end
  assign b = a;
endmodule
