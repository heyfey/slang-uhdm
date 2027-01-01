module top #(parameter P = 1) (input logic a, output logic b, output logic c);
  if (P == 1) begin : n
    assign b = a;
  end
  if (P == 1) begin
    assign c = a;
  end
endmodule
