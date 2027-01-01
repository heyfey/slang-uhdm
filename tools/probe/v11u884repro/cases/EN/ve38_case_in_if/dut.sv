module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  if (1) case (P) 1 : begin end endcase
  if (1) begin logic f; end
endmodule
