module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  for (genvar i = 0; i < 2; i++) begin : L
    if (P == 1) begin end
    if (1) begin logic f; end
  end
endmodule
