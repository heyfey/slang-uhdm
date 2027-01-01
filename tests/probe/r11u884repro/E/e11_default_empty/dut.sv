module top #(parameter P = 3) (input logic a, output logic b);
  logic c;
  case (P)
    0 : begin assign c = a; end
    default : begin end
  endcase
  assign b = a;
endmodule
