module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  final begin
    c = 1'b0;
  end
  always_comb begin
    c = a;
  end
  if (P == 1) begin
    assign b = a;
  end
endmodule
