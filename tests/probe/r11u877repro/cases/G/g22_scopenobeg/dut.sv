module top #(parameter P = 1) (input logic a, output logic b);
  if (P == 1) begin
    logic c;
    always @(a)
      c = a;
    if (P > 0) begin
      assign b = c;
    end
  end
endmodule
