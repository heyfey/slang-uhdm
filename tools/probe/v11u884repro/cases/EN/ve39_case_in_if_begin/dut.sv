module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  if (1) begin case (P) 1 : begin end endcase end
  if (1) begin logic f; end
endmodule
