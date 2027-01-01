module top #(parameter P = 1) (input logic a, output logic b);
  assign b = a;
  for (genvar i = 0; i < 3; i++) begin : g
    if (P == 1) begin end
  end
endmodule
