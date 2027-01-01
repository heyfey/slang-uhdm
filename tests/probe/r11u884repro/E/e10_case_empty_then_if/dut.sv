module top #(parameter P = 0) (input logic a, output logic b);
  logic c;
  case (P)
    0 : begin end
    1 : begin assign c = a; end
  endcase
  if (P == 0) begin assign c = a; end
  assign b = c;
endmodule
