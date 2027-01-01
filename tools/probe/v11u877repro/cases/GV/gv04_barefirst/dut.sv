module top #(parameter P = 1) (input logic a, output logic b);
  logic c, d;
  generate
    begin
      assign d = a;
    end
  endgenerate
  always @(a) begin
    c = a;
  end
  if (P == 1) begin
    assign b = a;
  end
endmodule
