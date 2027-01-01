module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always @(a) begin : nb
    c = a;
  end
  if (P == 1) begin
    assign b = a;
  end
endmodule
