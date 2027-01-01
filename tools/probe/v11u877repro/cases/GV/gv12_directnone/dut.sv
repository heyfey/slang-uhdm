module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always @(a)
    if (a)
      c = 1;
  if (P > 0)
    if (P == 1) begin
      assign b = a;
    end
endmodule
