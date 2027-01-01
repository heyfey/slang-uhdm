module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  case (P) 0, 1 : begin end default : begin logic q; end endcase
  if (1) begin logic f; end
endmodule
