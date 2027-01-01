module top #(parameter P = 0) (input logic a, output logic b);
  logic c;
  if (P == 1) begin assign c = a; end
  else begin end
  assign b = a;
endmodule
