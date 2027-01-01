module top #(parameter P = 1) (input logic a, output logic b);
  logic c;
  always @(a)
    if (a) begin
      c = 1;
    end
  if (P > 0)
    if (P == 1) assign b = a;
endmodule
