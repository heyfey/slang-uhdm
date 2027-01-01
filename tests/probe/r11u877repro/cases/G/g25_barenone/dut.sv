module top #(parameter P = 1) (input logic a, output logic b, output logic c);
  generate
    assign c = a;
  endgenerate
  if (P == 1) begin
    assign b = a;
  end
endmodule
