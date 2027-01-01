module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  if (P == 1) begin assign c = a; end
  assign b = c;
endmodule
