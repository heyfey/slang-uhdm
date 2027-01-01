module top #(parameter P = 1) (input logic a, output logic b);
  if (P == 1) begin : n
    logic c;
    always @(a) begin
      c = a;
    end
    if (P > 0) begin
      assign b = c;
    end
  end
endmodule
