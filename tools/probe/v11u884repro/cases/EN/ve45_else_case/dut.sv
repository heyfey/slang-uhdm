module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  if (P == 0) begin logic q; end else case (P) 1 : begin end endcase
  if (1) begin logic f; end
endmodule
