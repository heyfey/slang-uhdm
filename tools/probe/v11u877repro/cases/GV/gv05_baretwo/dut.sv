module top #(parameter P = 1) (input logic a, output logic b);
  logic c, d, e;
  always @(a) begin
    c = a;
  end
  generate
    begin
      assign d = a;
    end
  endgenerate
  generate
    begin
      assign e = a;
    end
  endgenerate
  if (P == 1) begin
    assign b = a;
  end
endmodule
