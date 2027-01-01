module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  case (P)
    0 : begin end
    1 : begin assign c = a; end
  endcase
  assign b = c;
endmodule
