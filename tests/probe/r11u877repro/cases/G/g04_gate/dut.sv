module top #(parameter P = 1) (input logic a, output logic b);
  wire c;
  buf b1 (c, a);
  if (P == 1) begin
    assign b = c;
  end
endmodule
