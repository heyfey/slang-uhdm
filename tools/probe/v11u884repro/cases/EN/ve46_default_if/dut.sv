module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  case (P) 0 : begin logic q; end default : if (1) begin end endcase
  if (1) begin logic f; end
endmodule
