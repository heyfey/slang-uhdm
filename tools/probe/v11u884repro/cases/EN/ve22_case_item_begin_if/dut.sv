module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  case (P) 1 : begin if (1) begin end end endcase
  if (1) begin logic f; end
endmodule
